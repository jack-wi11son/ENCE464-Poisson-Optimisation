#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <pthread.h>

/**
 * poisson.c
 * Implementation of a Poisson solver.
 *
 * This template handles the basic program launch, argument parsing, and memory
 * allocation required to implement the solver *at its most basic level*. You
 * will likely need to allocate more memory, add threading support, account for
 * cache locality, etc...
 *
 * TODO:
 * 1 - Read through this example, understand what it does and what it gives you
 *     to work with.
 * 2 - Implement the basic algorithm and get a correct output.
 * 3 - Add a timer to track how long your execution takes.
 * 4 - Profile your solution and identify weaknesses.
 * 5 - Improve it!
 * 6 - Remember that this is now *your* code and *you* should modify it however
 *     needed to solve the assignment.
 *
 * See the lab notes for a guide on profiling and an introduction to
 * multithreading (see also threads.c which is reference by the lab notes).
 */


/* Block struct for tiling */
typedef struct {
    int k0, k1;
    int j0, j1;
    int i0, i1;
} Block;

// Thread struct
typedef struct {
    int id;
    int n;
    int iterations;
    double * restrict *curr;
    double * restrict *next;
    double * restrict source;
    double delta2;
    pthread_barrier_t *barrier;

    /* Blocking info */
    Block *blocks;
    int block_start;  // inclusive
    int block_end;    // exclusive
    bool debug;
} ThreadArgs;

// Thread worker function
void* worker(void* arg) {
    ThreadArgs* a = (ThreadArgs*)arg;
    const int n = a->n;
    const double inv6 = 1.0 / 6.0;

    if (a->debug) {
        printf("Thread %d: working on blocks ", a->id);
        for (int b = a->block_start; b < a->block_end; ++b) {
            printf("[%d,%d,%d] ", a->blocks[b].i0, a->blocks[b].j0, a->blocks[b].k0);
        }
        printf("\n");
    }

    for (int it = 0; it < a->iterations; it++) {
        double * restrict curr = *(a->curr);
        double * restrict next = *(a->next);

        /* Apply Dirichlet only for blocks that touch i=0 or i=n-1 */
        for (int b = a->block_start; b < a->block_end; ++b) {
            Block bl = a->blocks[b];
            if (bl.i0 > 0 && bl.i1 < n) continue;  // skip internal blocks

            for (int k = bl.k0; k < bl.k1; ++k) {
                int kn_base = k * n * n;
                for (int j = bl.j0; j < bl.j1; ++j) {
                    int base = kn_base + j * n;
                    if (bl.i0 == 0)   { curr[base + 0]   = -2.0; next[base + 0]   = -2.0; }
                    if (bl.i1 == n)   { curr[base + n-1] =  1.0; next[base + n-1] =  1.0; }
                }
            }
        }

        /* Compute updates for all assigned blocks */
        for (int b = a->block_start; b < a->block_end; ++b) {
            Block bl = a->blocks[b];
            for (int k = bl.k0; k < bl.k1; ++k) {
                int kn = k * n * n;
                int kp_layer = (k < n - 1) ? (k + 1) * n * n : (k - 1) * n * n;
                int km_layer = (k > 0)     ? (k - 1) * n * n : (k + 1) * n * n;

                for (int j = bl.j0; j < bl.j1; ++j) {
                    int base = kn + j * n;
                    int jp_base = (j < n - 1) ? base + n : base - n;
                    int jm_base = (j > 0)     ? base - n : base + n;
                    int kp_base = kp_layer + j * n;
                    int km_base = km_layer + j * n;

                    double * restrict curr_row = curr + base;
                    double * restrict curr_jp  = curr + jp_base;
                    double * restrict curr_jm  = curr + jm_base;
                    double * restrict curr_kp  = curr + kp_base;
                    double * restrict curr_km  = curr + km_base;
                    double * restrict next_row = next + base;

                    int i_start = bl.i0; if (i_start < 1) i_start = 1;
                    int i_end   = bl.i1; if (i_end > n-1) i_end = n-1;

                    #pragma GCC ivdep
                    for (int i = i_start; i < i_end; ++i) {
                        next_row[i] = inv6 * (
                            curr_row[i+1] +
                            curr_row[i-1] +
                            curr_jp[i] +
                            curr_jm[i] +
                            curr_kp[i] +
                            curr_km[i] -
                            a->delta2 * a->source[base + i]
                        );
                    }
                }
            }
        }

        pthread_barrier_wait(a->barrier);

        if (a->id == 0) {
            double *tmp = *(a->curr);
            *(a->curr) = *(a->next);
            *(a->next) = tmp;
        }

        pthread_barrier_wait(a->barrier);
    }
    return NULL;
}

/**
 * @brief Solve Poissons equation for a given cube with mixed boundary conditions.
 *
 * @param n             The edge length of the cube. n^3 number of elements.
 * @param source        Pointer to the source term cube, a.k.a. forcing function.
 * @param iterations    Number of iterations to perform.
 * @param threads       Number of threads to use for solving.
 * @param delta         Grid spacing.
 * @param debug         Set to true when operating in debug mode to enable verbose logging.
 * @return double*      Solution to Poissons equation.  Caller must free.
 */
double* run_poisson (int n, double *source, int iterations, int num_threads, float delta, bool debug)
{
    /* Prepare threading */
    pthread_t *threads = malloc(sizeof(pthread_t) * num_threads);
    ThreadArgs *args = malloc(sizeof(ThreadArgs) * num_threads);
    pthread_barrier_t barrier;
    pthread_barrier_init(&barrier, NULL, (unsigned)num_threads);
    

    if (debug)
    {
        printf ("Starting solver with:\n"
               "n = %i\n"
               "iterations = %i\n"
               "threads = %i\n"
               "delta = %f\n",
               n, iterations, num_threads, delta);
    }

    // Allocate some buffers to calculate the solution in
    // Old
    //double *curr = (double*)calloc(n * n * n, sizeof(double));
    //double *next = (double*)calloc(n * n * n, sizeof(double));

    /* allocate 64-byte aligned arrays so SIMD loads/stores can be aligned */
    double * restrict curr;
    double * restrict next;
    size_t elems = (size_t)n * n * n;
    if (posix_memalign((void**)&curr, 64, elems * sizeof(double)) != 0) {
        fprintf(stderr, "posix_memalign(curr) failed\n");
        exit(EXIT_FAILURE);
    }
    if (posix_memalign((void**)&next, 64, elems * sizeof(double)) != 0) {
        free(curr);
        fprintf(stderr, "posix_memalign(next) failed\n");
        exit(EXIT_FAILURE);
    }
    /* zero them like calloc */
    memset(curr, 0, elems * sizeof(double));
    memset(next, 0, elems * sizeof(double));

    // Ensure we haven't run out of memory
    if (curr == NULL || next == NULL)
    {
        fprintf (stderr, "Error: ran out of memory when trying to allocate %i sized cube\n", n);
        exit (EXIT_FAILURE);
    }

    // TODO: solve Poisson's equation for the given inputs

    double delta2 = delta * delta;

    // pick tile size based on cache, 18 fits L1 (48KB) well for double arrays
    // 63 fits L2 well (2048KB)
    // Pick even numbers, powers of two or multiples of 8/16.
    int T = 48;
    if (T > n) T = n;

    // Create blocks
    int max_blocks_est = ((n + T - 1)/T)*((n + T - 1)/T)*((n + T - 1)/T);
    Block *blocks = malloc(sizeof(Block)*max_blocks_est);
    int block_count = 0;

    for (int kk = 0; kk < n; kk += T) {
        int k1 = (kk + T > n) ? n : kk + T;
        for (int jj = 0; jj < n; jj += T) {
            int j1 = (jj + T > n) ? n : jj + T;
            for (int ii = 0; ii < n; ii += T) {
                int i1 = (ii + T > n) ? n : ii + T;
                blocks[block_count++] = (Block){kk, k1, jj, j1, ii, i1};
            }
        }
    }

    /* --- Robust round-robin: build per-thread block lists (two-pass) --- */

    /* initialize common args fields (except blocks) */
    for (int t = 0; t < num_threads; ++t) {
        args[t].id = t;
        args[t].n = n;
        args[t].iterations = iterations;
        args[t].curr = &curr;
        args[t].next = &next;
        args[t].source = source;
        args[t].delta2 = delta2;
        args[t].barrier = &barrier;
        args[t].blocks = NULL;      // will set to per-thread array below
        args[t].block_start = 0;
        args[t].block_end = 0;
        args[t].debug = debug;
    }

    /* 1) count how many blocks each thread will get (round-robin) */
    int *counts = calloc((size_t)num_threads, sizeof(int));
    if (!counts) { fprintf(stderr, "alloc failed\n"); exit(EXIT_FAILURE); }
    for (int b = 0; b < block_count; ++b) {
        counts[b % num_threads] += 1;
    }

    /* 2) allocate per-thread block arrays */
    Block **thread_blocks = malloc(sizeof(Block*) * (size_t)num_threads);
    if (!thread_blocks) { fprintf(stderr, "alloc failed\n"); exit(EXIT_FAILURE); }
    for (int t = 0; t < num_threads; ++t) {
        if (counts[t] > 0) {
            thread_blocks[t] = malloc(sizeof(Block) * (size_t)counts[t]);
            if (!thread_blocks[t]) { fprintf(stderr, "alloc failed\n"); exit(EXIT_FAILURE); }
        } else {
            thread_blocks[t] = NULL;
        }
    }

    /* 3) fill them (round-robin) */
    int *fill_idx = calloc((size_t)num_threads, sizeof(int));
    if (!fill_idx) { fprintf(stderr, "alloc failed\n"); exit(EXIT_FAILURE); }
    for (int b = 0; b < block_count; ++b) {
        int t = b % num_threads;
        thread_blocks[t][ fill_idx[t]++ ] = blocks[b];
    }

    // After filling blocks[], block_count set
    int base_per = block_count / num_threads;
    int rem = block_count % num_threads;
    int idx = 0;
    for (int t = 0; t < num_threads; ++t) {
        int cnt = base_per + (t < rem ? 1 : 0);
        args[t].blocks = blocks;          // point to same big array
        args[t].block_start = idx;
        args[t].block_end   = idx + cnt;
        idx += cnt;
    }

    /* free helper fill_idx (keep counts, thread_blocks for later cleanup) */
    free(fill_idx);

    if (debug) {
        for (int t=0; t<num_threads; ++t) {
            printf("thread %d: blocks=%d\n", t, counts[t]);
        }
    }

    // Launch threads
    for (int i=0;i<num_threads;i++) {
        if (pthread_create(&threads[i],NULL,&worker,&args[i])!=0) {
            fprintf (stderr, "Error creating worker thread! #%i\n", i);
            // Cleanup
            for (int j = 0; j < i; ++j) pthread_join(threads[j], NULL);
            pthread_barrier_destroy(&barrier);
            free(threads); free(args);
            free(curr); free(next);
            exit (EXIT_FAILURE);
        }
    }

    // Wait for threads to finish
    for (int i = 0; i < num_threads; i++) {
        pthread_join(threads[i], NULL);
    }

    /* cleanup per-thread block arrays */
    for (int t = 0; t < num_threads; ++t) {
        free(thread_blocks[t]);  /* safe if NULL */
    }
    free(thread_blocks);
    free(counts);
    free(blocks); /* you still own the original blocks[] array */

    // Cleanup
    pthread_barrier_destroy(&barrier);
    free(threads);
    free(args);

    // Free one of the buffers and return the correct answer in the other.
    // The caller is now responsible for free'ing the returned pointer.
    free (next);

    if (debug)
    {
        printf ("Finished solving.\n");
    }

    return curr;
}
