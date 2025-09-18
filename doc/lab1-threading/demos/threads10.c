#include <pthread.h>
#include <stdlib.h>
#include <stdio.h>
#include <unistd.h>

#define NUM_THREADS     10


void* worker (void* num)
{
    usleep (rand () % 1000000);
    
    int* numprint = (int*)num;
    putchar ('\t');

    printf ("%i", *numprint);
    // Delay a random amount up to 1 second
    usleep (rand () % 1000000);

    return NULL;
}


int main (int argc, char** argv)
{
    pthread_t threads[NUM_THREADS];
    int nums[NUM_THREADS];

    for (int i = 1; i <= NUM_THREADS; i++)
    {
        nums[i-1] = i;
    }

    for (int i = 1; i <= NUM_THREADS; i++)
    {
        // Create the worker thread
        if (pthread_create (&threads[i-1], NULL, &worker, &nums[i-1]) != 0)
        {
            fprintf (stderr, "Error creating worker thread!\n");
            return EXIT_FAILURE;
        }

    }

    // Wait for all the threads to finish using join ()
    for (int i = 0; i < NUM_THREADS; i++)
    {
        pthread_join (threads[i], NULL);
    }
    printf("\n");
    return EXIT_SUCCESS;
}