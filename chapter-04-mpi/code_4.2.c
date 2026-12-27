/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 4.2 (Програмен код 4.2)                               *
 * Purpose:  Parallel array processing via data partitioning by rank    *
 *                                                                      *
 * Compile:  mpicc -O3 code_4.2.c -o code_4.2                           *
 * Run:      mpirun -np 4 ./code_4.2                                    *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <mpi.h>

#define N 10000

int main(int argc, char **argv)
{
    int MyRank, NumProc;
    int array[N];
    int i, start, end;
    long local_sum = 0;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &MyRank);
    MPI_Comm_size(MPI_COMM_WORLD, &NumProc);

    /* Общ блок 1: Инициализация на масива от всеки процес */
    for (i = 0; i < N; i++) {
        array[i] = 1;
    }

    /* Определяне на границите за конкретния процес (при NumProc = 4, блокът е 2500) */
    int chunk = N / NumProc;
    start = MyRank * chunk;
    end = start + chunk - 1;

    /* Специфична работа върху съответната част от данните */
    for (i = start; i <= end; i++) {
        local_sum += array[i];
    }

    /* Общ блок 2: Извеждане на резултата от локалната обработка */
    printf("Process %d processed elements [%d..%d], local sum = %ld\n",
           MyRank, start, end, local_sum);

    MPI_Finalize();
    return 0;
}
