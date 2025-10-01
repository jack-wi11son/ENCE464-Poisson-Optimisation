#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>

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
double* run_poisson (int n, double *source, int iterations, int threads, float delta, bool debug)
{
    if (debug)
    {
        printf ("Starting solver with:\n"
               "n = %i\n"
               "iterations = %i\n"
               "threads = %i\n"
               "delta = %f\n",
               n, iterations, threads, delta);
    }

    // Allocate some buffers to calculate the solution in
    double *curr = (double*)calloc (n * n * n, sizeof (double));
    double *next = (double*)calloc (n * n * n, sizeof (double));

    // Ensure we haven't run out of memory
    if (curr == NULL || next == NULL)
    {
        fprintf (stderr, "Error: ran out of memory when trying to allocate %i sized cube\n", n);
        exit (EXIT_FAILURE);
    }

    // TODO: solve Poisson's equation for the given inputs

    double delta2 = delta * delta;

    // Main Jacobi loop
    for (int it = 0; it < iterations; it++)
    {
        // Update interior voxels using Jacobi relaxation
        for (int k = 1; k < n-1; k++) {
            for (int j = 1; j < n-1; j++) {
                for (int i = 1; i < n-1; i++) {
                    int idx = (k * n + j) * n + i;
                    next[idx] = (1.0/6.0) * (
                        curr[idx+1] + curr[idx-1] +
                        curr[idx+n] + curr[idx-n] +
                        curr[idx + n*n] + curr[idx - n*n]
                        - (delta2 * source[idx])
                    );
                }
            }
        }

        // --- Apply boundary conditions ---
        // Dirichlet: fixed potentials
        for (int j = 0; j < n; j++) {
            for (int k = 0; k < n; k++) {
                next[(k*n + j)*n + 0]     = -2.0;  // i = 0
                next[(k*n + j)*n + n-1]  =  1.0;  // i = n-1
            }
        }

        // Neumann: copy inside neighbor
        for (int i = 0; i < n; i++) {
            for (int k = 0; k < n; k++) {
                next[(k*n + 0)*n + i]     = next[(k*n + 1)*n + i];     // j=0
                next[(k*n + (n-1))*n + i] = next[(k*n + (n-2))*n + i]; // j=n-1
            }
            for (int j = 0; j < n; j++) {
                next[(0*n + j)*n + i]     = next[(1*n + j)*n + i];     // k=0
                next[((n-1)*n + j)*n + i] = next[((n-2)*n + j)*n + i]; // k=n-1
            }
        }

        // Swap buffers
        double *tmp = curr;
        curr = next;
        next = tmp;
    }

    // Free one of the buffers and return the correct answer in the other.
    // The caller is now responsible for free'ing the returned pointer.
    free (next);

    if (debug)
    {
        printf ("Finished solving.\n");
    }

    return curr;
}
