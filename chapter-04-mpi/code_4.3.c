/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 4.3 (Програмен код 4.3)                               *
 * Purpose:  Dynamic task distribution using the Master-Worker strategy *
 *                                                                      *
 * Compile:  mpicc -O3 code_4.3.c -o code_4.3                           *
 * Run:      mpirun -np 4 ./code_4.3                                    *
 *                                                                      *
 ************************************************************************/


#define _CRT_SECURE_NO_WARNINGS /* allow plain scanf under MSVC */
#include <mpi.h>
#include <stdio.h>
#include <stdlib.h>

#define TAG_WORK   1
#define TAG_RESULT 2
#define TAG_STOP   3

static int is_prime(long long n) {
	if (n < 2) return 0;
	if (n == 2) return 1;
	if (n % 2 == 0) return 0;
	for (long long d = 3; d <= n / d; d += 2)
	if (n % d == 0) return 0;
	return 1;
}

typedef struct {
	long long next;
	long long N, B;
	int done;
} BlockGen;

static void gen_init(BlockGen *g, long long first, long long N, long long B) {
	g->next = first;
	g->N = N;
	g->B = B;
	g->done = (first > N);
}


static int next_block(BlockGen *g, long long block[2]) {
	if (g->done) return 0;
	block[0] = g->next;
	long long remaining = g->N - g->next + 1;
	if (g->B >= remaining) {
		/* Last block: mark done instead of computing N + 1, which
		could overflow when N == LLONG_MAX. */
		block[1] = g->N;
		g->done = 1;
	} else {
		block[1] = g->next + g->B - 1;
		g->next = block[1] + 1;
	}
	return 1;
}

int main(int argc, char **argv) {
	MPI_Init(&argc, &argv);
	int rank, size;
	MPI_Comm_rank(MPI_COMM_WORLD, &rank);
	MPI_Comm_size(MPI_COMM_WORLD, &size);

	int valid = 1;
	long long N = 0, B = 0;
	if (rank == 0) {
		printf("Enter N and size of blocks for workers (B): ");
		fflush(stdout);
		if (scanf("%lld %lld", &N, &B) != 2 || B < 1 || N < 2 || size < 2) {
			fprintf(stderr, "Need N >= 2 and B >= 1, and at least 2 processes.\n");
			valid = 0;
		}
	}
	MPI_Bcast(&valid, 1, MPI_INT, 0, MPI_COMM_WORLD);
	if (!valid) {
		MPI_Finalize();
		return EXIT_FAILURE;
	}

	if (rank == 0) {
		BlockGen gen;
		gen_init(&gen, 2, N, B);
		long long total = 0, blocks = 0;
		int active = 0;
		double start = MPI_Wtime();
		for (int worker = 1; worker < size; ++worker) {
			long long task[2];
			if (next_block(&gen, task)) {
				MPI_Send(task, 2, MPI_LONG_LONG, worker, TAG_WORK, MPI_COMM_WORLD);
				++active;
				++blocks;
			} else {
				MPI_Send(NULL, 0, MPI_BYTE, worker, TAG_STOP, MPI_COMM_WORLD);
			}
		}
		while (active > 0) {
			long long partial;
			MPI_Status status;
			MPI_Recv(&partial, 1, MPI_LONG_LONG, MPI_ANY_SOURCE,
			TAG_RESULT, MPI_COMM_WORLD, &status);
			total += partial;
			int worker = status.MPI_SOURCE;
			long long task[2];
			if (next_block(&gen, task)) {
				MPI_Send(task, 2, MPI_LONG_LONG, worker, TAG_WORK, MPI_COMM_WORLD);
				++blocks;
			} else {
				MPI_Send(NULL, 0, MPI_BYTE, worker, TAG_STOP, MPI_COMM_WORLD);
				--active;
			}
		}
		printf("Primes in [2,%lld]: %lld; blocks: %lld; workers: %d; time: %.6f s\n",N, total, blocks, size - 1, MPI_Wtime() - start);
	} else {
		for (;;) {
			long long task[2];
			MPI_Status status;
			MPI_Recv(task, 2, MPI_LONG_LONG, 0, MPI_ANY_TAG,
			MPI_COMM_WORLD, &status);
			if (status.MPI_TAG == TAG_STOP) break;
			long long partial = 0;
			for (long long n = task[0]; n <= task[1]; ++n) {
				partial += is_prime(n);
				if (n == task[1]) break;
			}
			MPI_Send(&partial, 1, MPI_LONG_LONG, 0, TAG_RESULT, MPI_COMM_WORLD);
		}
	}
	MPI_Finalize();
	return EXIT_SUCCESS;
}
