/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 4.1 (Програмен код 4.1)                               *
 * Purpose:  Task distribution by process rank (SPMD model in MPI)      *
 *                                                                      *
 * Compile:  mpicc -O3 code_4.1.c -o code_4.1                           *
 * Run:      mpirun -np 4 ./code_4.1                                    *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <mpi.h>

void task_A(void);
void task_B(void);
void task_C(void);

int main(int argc, char **argv)
{
    int MyRank, NumProc;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &MyRank);
    MPI_Comm_size(MPI_COMM_WORLD, &NumProc);

    /* Обща част за всички процеси */
    printf("Process %d of %d is running\n", MyRank, NumProc);

    if (MyRank == 0) {
        /* Код, изпълнен само от процес 0 */
        task_A();
    }
    else if (MyRank == 1) {
        /* Код, изпълнен само от процес 1 */
        task_B();
    }
    else if (MyRank == 2) {
        /* Код, изпълнен само от процес 2 */
        task_C();
    }
    else {
        /* Код, изпълнен от останалите процеси */
        printf("Process %d performs another task\n", MyRank);
    }

    /* Отново обща част за всички процеси */
    printf("Process %d finished its local work\n", MyRank);

    MPI_Finalize();
    return 0;
}

void task_A(void) {
    printf("Process 0 performs task A\n");
}

void task_B(void) {
    printf("Process 1 performs task B\n");
}

void task_C(void) {
    printf("Process 2 performs task C\n");
}

