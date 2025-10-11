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

// Thread struct
typedef struct {
    int id;
    int n;
    int iterations;
    /* pointer-to-pointer where the pointed arrays are restrict-qualified */
    double * restrict *curr;
    double * restrict *next;
    double * restrict source;
    double delta2;
    int k_start;
    int k_end;
    pthread_barrier_t *barrier;
} ThreadArgs;

// Thread worker function
void* worker(void* arg) {
    ThreadArgs* a = (ThreadArgs*)arg;
    for (int it = 0; it < a->iterations; it++) {

        // Read current pointers for this iteration
        // double *curr = *(a->curr);
        // double *next = *(a->next);
        // Add restrict
        double * restrict curr = *(a->curr);
        double * restrict next = *(a->next);


        // Ensure curr contains Dirichlet i-boundaries so reads are valid
        for (int j = 0; j < a->n; j++) {
            for (int k = a->k_start; k < a->k_end; k++) {
                curr[(k*a->n + j)*a->n + 0]    = -2.0; // i = 0
                curr[(k*a->n + j)*a->n + a->n-1] =  1.0; // i = n-1
            }
        }

        // Update all non-Dirichlet nodes (i in 1..n-2), handling Neumann by mirroring
        for (int k = a->k_start; k < a->k_end; k++) {
            int kn = k * a->n * a->n;

            /* layer base for k+1 and k-1 (mirrored at boundaries) */
            int kp_layer = (k < a->n - 1) ? (k + 1) * a->n * a->n : (k - 1) * a->n * a->n;
            int km_layer = (k > 0)     ? (k - 1) * a->n * a->n : (k + 1) * a->n * a->n;

            for (int j = 0; j < a->n; j++) {
                int base = kn + j * a->n;             // base index for (k,j,i=0)
                int jp_base = (j < a->n - 1) ? base + a->n : base - a->n; // (k, j+1) or mirror
                int jm_base = (j > 0)     ? base - a->n : base + a->n; // (k, j-1) or mirror

                /* IMPORTANT: add j*n to layer bases to get the correct row in the neighbour layer */
                int kp_base = kp_layer + j * a->n;    // base for (k+1, j, i=0) or mirrored
                int km_base = km_layer + j * a->n;    // base for (k-1, j, i=0) or mirrored

                double * restrict curr_row = curr + base;
                double * restrict curr_jp  = curr + jp_base;
                double * restrict curr_jm  = curr + jm_base;
                double * restrict curr_kp  = curr + kp_base;
                double * restrict curr_km  = curr + km_base;
                double * restrict next_row = next + base;
                const double inv6 = 1.0 / 6.0;

                #pragma GCC ivdep // ignore assumed vector dependencies
                for (int i = 1; i < a->n-1; ++i) {
                    next_row[i] = inv6 * (
                        curr_row[i+1] + 
                        curr_row[i-1] +
                        curr_jp[i] + 
                        curr_jm[i] +
                        curr_kp[i] + 
                        curr_km[i] -
                        a->delta2 * 
                        a->source[base + i]
                    );
                }
            }
        }

        // Re-apply Dirichlet to next (keep fixed potentials)
        for (int j = 0; j < a->n; j++) {
            for (int k = a->k_start; k < a->k_end; k++) {
                next[(k*a->n + j)*a->n + 0]     = -2.0;  // i = 0
                next[(k*a->n + j)*a->n + a->n-1]  =  1.0;  // i = n-1
            }
        }

        pthread_barrier_wait(a->barrier);

        // swap only once per iteration — let thread 0 do it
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

    // Deligate work to threads
    for (int i = 0; i < num_threads; i++)
    {
        // Fill in the arguments to the worker
        args[i].id = i;
        args[i].n = n;
        args[i].iterations = iterations;
        args[i].curr = &curr;
        args[i].next = &next;
        args[i].source = source;
        args[i].delta2 = delta2;
        args[i].barrier = &barrier;

        // Divide k dimension evenly
        args[i].k_start = (n * i) / num_threads;
        args[i].k_end   = (n * (i + 1)) / num_threads;

        // Create the worker thread
        if (pthread_create (&threads[i], NULL, &worker, &args[i]) != 0)
        {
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
