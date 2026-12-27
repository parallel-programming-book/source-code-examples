/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 3.2 (Програмен код 3.2)                               *
 * Purpose:  Divide-and-conquer example: recursive sum with OpenMP tasks*
 *                                                                      *
 * Compile:  gcc -O3 -fopenmp code_3.2.c -o code_3.2                    *
 * Run:      ./code_3.2                                                 *
 *                                                                      *
 ************************************************************************/

#include <omp.h>
#include <stdio.h>
#include <stdlib.h>

static long long seq_sum(const int *a, int l, int r) {
    long long s = 0;
    for (int i = l; i < r; i++) s += a[i];
    return s;
}

static long long dc_sum(const int *a, int l, int r, int cutoff) {
    int n = r - l;
    if (n <= cutoff) return seq_sum(a, l, r);
    int m = l + n / 2;
    long long s1 = 0, s2 = 0;
    /* taskgroup гарантира, че и двете задачи приключват
       преди да върнем s1+s2, независимо от това как се планират. */
    #pragma omp taskgroup
    {
        /* if(...) контролира дали да се създаде реална задача:
           при малки парчета задачата не се отлага, а се изпълнява веднага, за да се намали overhead-ът. */
        #pragma omp task shared(s1) if (n > 2*cutoff)
        s1 = dc_sum(a, l, m, cutoff);
        #pragma omp task shared(s2) if (n > 2*cutoff)
        s2 = dc_sum(a, m, r, cutoff);
    }
    return s1 + s2;
}

int main(void) {
    const int N = 1 << 20;
    const int cutoff = 1 << 13;
    int *a = (int*)malloc((size_t)N * sizeof(int));
    if (!a) return 1;
    for (int i = 0; i < N; i++) a[i] = 1;
    long long result = 0;
    /* Типичен шаблон:
       parallel -> създава нишки
       single   -> само една нишка създава задачите, всички ги изпълняват */
    #pragma omp parallel
    {
        #pragma omp single
        result = dc_sum(a, 0, N, cutoff);
    }
    printf("sum = %lld (expected %d)\n", result, N);
    free(a);
    return 0;
}
