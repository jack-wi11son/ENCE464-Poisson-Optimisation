#include <stdint.h>
#include <stdbool.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

// Default location and amplitude of source point
#define DEFAULT_X(n) (n/2)
#define DEFAULT_Y(n) (n/2)
#define DEFAULT_Z(n) (n/2)
#define DEFAULT_AMPLITUDE 1.0

/**
 * poisson.c
 * Implementation of a Poisson solver with Dirichlet boundary conditions.
 *
 * This template handles the basic program launch, argument parsing, and memory
 * allocation required to implement the solver *at its most basic level*. You
 * will likely need to allocate more memory, add threading support, account for
 * cache locality, etc...
 *
 * BUILDING:
 * gcc -o poisson poisson.c -lpthread
 *
 * [note: linking pthread isn't strictly needed until you add your
 *        multithreading code]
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


// Global flag
// Set to true when operating in debug mode to enable verbose logging
static bool debug = false;


/**
 * @brief Solve Poissons equation for a given cube with Dirichlet boundary
 * conditions on all sides.
 *
 * @param n             The edge length of the cube. n^3 number of elements.
 * @param source        Pointer to the source term cube, a.k.a. forcing function.
 * @param iterations    Number of iterations to perform.
 * @param threads       Number of threads to use for solving.
 * @param delta         Grid spacing.
 * @return double*      Solution to Poissons equation.  Caller must free.
 */
double* poisson_mixed (int n, double *source, int iterations, int threads, float delta)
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

    // Free one of the buffers and return the correct answer in the other.
    // The caller is now responsible for free'ing the returned pointer.
    free (next);

    if (debug)
    {
        printf ("Finished solving.\n");
    }

    return curr;
}

/* CAUTION: The command parsing logic must function as provided 
* in order to run benchmark testing.
 */

void populate_source_distribution_from_file(FILE* file, double* source, int n)
{
    int x, y, z;
    double amplitude;

    for(int ii = 1; !feof(file); ii++) // scan till end of file
    {
        int num_matched = fscanf(file, "%d,%d,%d,%lf\n", &x,&y,&z,&amplitude);
        if (num_matched != 4) // Check elements are found in this line
        {
            fprintf (stderr, "Incorrect format for source coordinates (item %d) - please check README.\n", ii);
            exit (EXIT_FAILURE);
        }
        if (x < 0 || x > n-1 || y < 0 || y > n-1 || z < 0 || z > n-1) 
        {
            fprintf (stderr, "One or more coordinates out of range (item %d).\n", ii);
            exit (EXIT_FAILURE);
        }
        source[(z * n + y) * n + x] = amplitude;
    }
}

int main (int argc, char **argv)
{
    // Default settings for solver
    int iterations = 10;
    int n = 5;
    int threads = 1;
    float delta = 1;
    FILE* source_coordinates_file = NULL;

    int opt;

    // parse the command line arguments
    while  ( (opt = getopt (argc, argv, "h:n:i:s:t:d:")) != -1)
    {
        switch(opt)
        {
        case 'h':
            printf ("Usage: poisson [-n size] [-s source-coordinates-file] [-i iterations] "
                "[-t threads] [-d] (for debug mode)\n");
            return EXIT_SUCCESS;
        case 'n':
            n = atoi(optarg);
            break;
        case 'i':
            iterations = atoi(optarg);
            break;
        case 's':
            source_coordinates_file = fopen(optarg, "r");
            if (source_coordinates_file == NULL)
            {
                fprintf (stderr, "Could not open source coordinate file or file does not exist.\n");
                exit (EXIT_FAILURE);
            }
            break;
        case 't':
            threads = atoi(optarg);
            break;
        case 'd':
            debug = true;
            break;
        default:
            fprintf (stderr, "Usage: poisson [-n size] [-s-source-coordinates-file] [-i iterations] "
                "[-t threads] [-d] (for debug mode)\n");
            exit (EXIT_FAILURE);
        }
    }

    // Ensure we have an odd sized cube
    if (n % 2 == 0)
    {
        fprintf (stderr, "Error: n should be an odd number!\n");
        return EXIT_FAILURE;
    }

    // Create a source term with a single point in the centre
    double *source = (double*)calloc (n * n * n, sizeof (double));
    if (source == NULL)
    {
        fprintf (stderr, "Error: failed to allocated source term (n=%i)\n", n);
        return EXIT_FAILURE;
    }

    if (source_coordinates_file != NULL)
    {
        // read source file till end of file
        populate_source_distribution_from_file(source_coordinates_file, source, n);
    }
    else
    {
        // set default source point at center of cube
        source[(DEFAULT_Z(n) * n + DEFAULT_Y(n)) * n + DEFAULT_X(n)] = DEFAULT_AMPLITUDE;
    }

    // Calculate the resulting field with mixed boundary conditions
    double *result = poisson_mixed (n, source, iterations, threads, delta);

    // Print out the middle slice of the cube for validation
    for (int y = 0; y < n; ++y)
    {
        for (int x = 0; x < n; ++x)
        {
            printf ("%0.5f ", result[((n / 2) * n + y) * n + x]);
        }
        printf ("\n");
    }

    free (source);
    free (result);

    return EXIT_SUCCESS;
}
