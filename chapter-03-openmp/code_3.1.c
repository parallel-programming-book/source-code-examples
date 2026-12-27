/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 3.1 (Програмен код 3.1)                               *
 * Purpose:  Combining directives, clauses, and functions in OpenMP     *
 *                                                                      *
 * Compile:  gcc -O3 -fopenmp code_3.1.c -o code_3.1                    *
 * Run:      ./code_3.1                                                 *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <omp.h>

int main(void) {
    int N = 1000000;
    double sum = 0.0;

    // Runtime функция: таймер за общото време
    double t0 = omp_get_wtime();

    // Директива: parallel (паралелен регион)
    // Клаузи: num_threads, default(none), shared, reduction
    #pragma omp parallel num_threads(4) default(none) shared(N) reduction(+:sum)
    {
        // Runtime функции: идентификатор и брой нишки
        int tid  = omp_get_thread_num();
        int nthr = omp_get_num_threads();

        // Директива: for (разпределяне на итерациите)
        // Клауза: schedule(static,256)
        #pragma omp for schedule(static, 256)
        for (int i = 1; i <= N; i++) {
            sum += 1.0 / (double)i;
        }

        // Директива: single (изпълнява се от една нишка)
        #pragma omp single
        {
            printf("Threads used: %d\n", nthr);
        }

        // Директива: critical (защитен изход, за да не се смесват редове)
        #pragma omp critical
        {
            printf("Thread %d finished its part.\n", tid);
        }
    }

    double t1 = omp_get_wtime();
    printf("sum = %.6f, time = %.3f s\n", sum, t1 - t0);

    return 0;
}
