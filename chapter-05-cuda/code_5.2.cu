/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.2 (Програмен код 5.2)                               *
 * Purpose:  Using different types of memory in CUDA                    *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.2.cu -o code_5.2                           *
 * Run:      ./code_5.2                                                 *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <cuda_runtime.h>

#define BLOCK_SIZE 256

// 1. Декларация на константна памет на устройството (GPU)
__constant__ float constArray[BLOCK_SIZE];  // Константна памет

// 2. Дефиниция на CUDA ядрото (kernel)
__global__ void memoryExample(float* globalInput, float* globalOutput, int n) {
	__shared__ float sharedArray[BLOCK_SIZE];  // Споделена памет (blockDim.x <= 256)

	int idx = threadIdx.x + blockIdx.x * blockDim.x; // глобален индекс

	// Копиране на данни от глобална в споделена памет
	if (idx < n) {
		sharedArray[threadIdx.x] = globalInput[idx];
	}

	// Синхронизация на нишките в блока
	__syncthreads();

	// Използване на константна памет
	// (Проверка idx < n е добра практика, за да не се чете неинициализирана споделена памет)
	if (idx < n) {
		float value = sharedArray[threadIdx.x] + constArray[threadIdx.x];

		// Запис в глобалната памет
		globalOutput[idx] = value;
	}
}

// 3. Главна функция — изпълнява се на хоста (CPU)
int main() {
	int n = 1000;                     // Общ брой елементи
	size_t size = n * sizeof(float);  // Размер на глобалните масиви в байтове
	size_t constSize = BLOCK_SIZE * sizeof(float); // Размер на константния масив

	// --- А. Заделяне и инициализация на памет на хоста (CPU) ---
	float* h_input = (float*)malloc(size);
	float* h_output = (float*)malloc(size);
	float h_const[BLOCK_SIZE];

	if (h_input == NULL || h_output == NULL) {
		printf("Error allocating host memory!\n");
		return -1;
	}

	// Попълване на входния масив (0.0, 1.0, 2.0, ...)
	for (int i = 0; i < n; i++) {
		h_input[i] = (float)i;
	}

	// Попълване на масива за константната памет (например всички елементи = 10.0)
	for (int i = 0; i < BLOCK_SIZE; i++) {
		h_const[i] = 10.0f;
	}

	// --- Б. Заделяне на глобална памет на устройството (GPU) ---
	float* d_input = NULL;
	float* d_output = NULL;
	cudaMalloc((void**)&d_input, size);
	cudaMalloc((void**)&d_output, size);

	// --- В. Копиране на данни от Host към Device ---
	// Копиране в глобалната памет
	cudaMemcpy(d_input, h_input, size, cudaMemcpyHostToDevice);

	// Копиране в константната памет (използва се специалната функция cudaMemcpyToSymbol)
	cudaMemcpyToSymbol(constArray, h_const, constSize);

	// --- Г. Конфигурация на мрежата (Grid) и блоковете (Blocks) ---
	int threadsPerBlock = BLOCK_SIZE; // 256 нишки в блок (съвпада с размера на shared/const)
	int blocksPerGrid = (n + threadsPerBlock - 1) / threadsPerBlock;

	// --- Д. Извикване (стартиране) на ядрото на GPU ---
	memoryExample << <blocksPerGrid, threadsPerBlock >> > (d_input, d_output, n);

	// Синхронизация: CPU изчаква GPU да приключи с изчисленията
	cudaDeviceSynchronize();

	// --- Е. Копиране на резултатите обратно от Device към Host ---
	cudaMemcpy(h_output, d_output, size, cudaMemcpyDeviceToHost);

	// --- Ж. Проверка на част от резултатите ---
	printf("First 5 results (input + constant 10.0):\n");

	for (int i = 0; i < 5; i++) {
		printf("output[%d] = %.1f\n", i, h_output[i]);
	}

	// --- З. Освобождаване на заделената памет ---
	cudaFree(d_input);
	cudaFree(d_output);
	free(h_input);
	free(h_output);

	return 0;
}
