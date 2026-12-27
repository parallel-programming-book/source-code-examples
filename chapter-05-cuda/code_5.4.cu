/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.4 (Програмен код 5.4)                               *
 * Purpose:  Vector addition in CUDA                                    *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.4.cu -o code_5.4                           *
 * Run:      ./code_5.4                                                 *
 *                                                                      *
 ************************************************************************/

#include <cuda_runtime.h>
#include <stdio.h>

__global__ void vectorAdd(float* A, float* B, float* C, int n) {
	int idx = threadIdx.x + blockIdx.x * blockDim.x;
	if (idx < n) {
		C[idx] = A[idx] + B[idx];
	}
}

int main() {
	int n = 1000;
	size_t size = n * sizeof(float);

	// Заделяне на  памет на хоста
	float* h_A = (float*)malloc(size);
	float* h_B = (float*)malloc(size);
	float* h_C = (float*)malloc(size);

	// Инициализация на данните
	for (int i = 0; i < n; i++) {
		h_A[i] = i;
		h_B[i] = i * 2.0f;
	}

	// Заделяне на  памет на устройството
	float* d_A, * d_B, * d_C;
	cudaMalloc(&d_A, size);
	cudaMalloc(&d_B, size);
	cudaMalloc(&d_C, size);

	// Копиране на данни към устройството
	cudaMemcpy(d_A, h_A, size, cudaMemcpyHostToDevice);
	cudaMemcpy(d_B, h_B, size, cudaMemcpyHostToDevice);

	// Конфигуриране на мрежата и стартиране на кернел
	int threadsPerBlock = 256;
	int numBlocks = (n + threadsPerBlock - 1) / threadsPerBlock;
	vectorAdd << <numBlocks, threadsPerBlock >> > (d_A, d_B, d_C, n);

	cudaDeviceSynchronize();  // Изчакване на завършването на кернел

	// Копиране на резултатите обратно към хоста
	cudaMemcpy(h_C, d_C, size, cudaMemcpyDeviceToHost);

	// Отпечатване на част от резултатите
	for (int i = 0; i < 10; i++) {
		printf("C[%d] = %f\n", i, h_C[i]);
	}

	// Освобождаване на паметта
	cudaFree(d_A);
	cudaFree(d_B);
	cudaFree(d_C);
	free(h_A);
	free(h_B);
	free(h_C);

	return 0;
}