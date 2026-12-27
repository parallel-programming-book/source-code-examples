/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.1 (Програмен код 5.1)                               *
 * Purpose:  Global thread index calculation in CUDA                    *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.1.cu -o code_5.1                           *
 * Run:      ./code_5.1                                                 *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <cuda_runtime.h>

// 1. Дефиниция на CUDA ядрото (kernel) — изпълнява се на GPU
__global__ void kernelFunction(float* data, int N) {
	// Глобален индекс на нишката
	int idx = threadIdx.x + blockIdx.x * blockDim.x;

	// Проверка на границите, за да не се достъпва памет извън масива
	if (idx < N) {
		data[idx] *= 2.0f; // Обработка на елемента
	}
}

// 2. Главна функция — изпълнява се на CPU (хост)
int main() {
	int N = 1000;                     // Общ брой елементи
	size_t size = N * sizeof(float);  // Размер на паметта в байтове

	// --- А. Заделяне и инициализация на памет на хоста (CPU) ---
	float* h_data = (float*)malloc(size);
	if (h_data == NULL) {
		printf("Грешка при заделяне на памет на хоста!\n");
		return -1;
	}

	// Попълване на входния масив с тестови стойности (0.0, 1.0, 2.0, ...)
	for (int i = 0; i < N; i++) {
		h_data[i] = (float)i;
	}

	// --- Б. Заделяне на глобална памет на устройството (GPU) ---
	float* d_data = NULL;
	cudaMalloc((void**)&d_data, size);

	// --- В. Копиране на входните данни от Host към Device ---
	cudaMemcpy(d_data, h_data, size, cudaMemcpyHostToDevice);

	// --- Г. Конфигурация на мрежата (Grid) и блоковете (Blocks) ---
	int threadsPerBlock = 256; // Брой нишки в един блок (обикновено кратно на 32)
	int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock; // Закръгляне нагоре

	// --- Д. Извикване (стартиране) на ядрото на GPU ---
	kernelFunction << <blocksPerGrid, threadsPerBlock >> > (d_data, N);

	// Синхронизация: CPU изчаква GPU да приключи с изчисленията
	cudaDeviceSynchronize();

	// --- Е. Копиране на резултатите обратно от Device към Host ---
	cudaMemcpy(h_data, d_data, size, cudaMemcpyDeviceToHost);

	// --- Ж. Проверка на част от резултатите ---
	printf("First 5 processed elements:\n");

	for (int i = 0; i < 5; i++) {
		printf("data[%d] = %.1f\n", i, h_data[i]);
	}

	// --- З. Освобождаване на заделената памет ---
	cudaFree(d_data); // Освобождаване на паметта на GPU
	free(h_data);     // Освобождаване на паметта на CPU

	return 0;
}
