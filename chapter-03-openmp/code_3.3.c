/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 3.3 (Програмен код 3.3)                               *
 * Purpose:  Variable scope management                                  *
 *                                                                      *
 * Compile:  gcc -O3 -fopenmp code_3.3.c -o code_3.3                    *
 * Run:      ./code_3.3                                                 *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <omp.h>

int main(void)
{
    int n = 100;
    int a[100];
    int offset = 5;
    int sum = 0;
    int last = 0;

    for (int i = 0; i < n; i++)
        a[i] = i;

    #pragma omp parallel for default(none)       \
        shared(a, n) firstprivate(offset)        \
        lastprivate(last) reduction(+:sum)
    for (int i = 0; i < n; i++) {
        int value = a[i] + offset;
        a[i] = value;
        sum += value;
        last = value;
    }

    printf("sum  = %d\n", sum);
    printf("last = %d\n", last);

    return 0;
}
