/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.3 (Програмен код 5.3)                               *
 * Purpose:  Inter-block communication in CUDA                          *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.3.cu -o code_5.3                           *
 * Run:      ./code_5.3                                                 *
 *                                                                      *
 ************************************************************************/

#include <stdio.h>
#include <cuda_runtime.h>

// 1. Първо ядро (kernel) — записва стойности в глобалната памет на GPU
__global__ void writeKernel(float* data, int N) {
	int idx = threadIdx.x + blockIdx.x * blockDim.x;
	if (idx < N) {
		data[idx] = idx * 2.0f; // Запис в глобалната памет
	}
}

// 2. Второ ядро (kernel) — чете стойностите от глобалната памет и ги отпечатва
__global__ void readKernel(float* data, int N) {
	int idx = threadIdx.x + blockIdx.x * blockDim.x;
	if (idx < N) {
		// Четене от глобалната памет
		printf("data[%d] = %f\n", idx, data[idx]);
	}
}

// 3. Главна функция — изпълнява се на хоста (CPU)
int main() {
	int N = 16;                       // По-малък брой елементи за прегледен изход от printf
	size_t size = N * sizeof(float);  // Размер на паметта в байтове

	// --- А. Заделяне на глобална памет на устройството (GPU) ---
	// (Не е необходимо заделяне на хост памет, тъй като данните се генерират и четат на GPU)
	float* d_data = NULL;
	cudaMalloc((void**)&d_data, size);

	// --- Б. Конфигурация на мрежата (Grid) и блоковете (Blocks) ---
	int threadsPerBlock = 8; // Брой нишки в един блок
	int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock; // Закръгляне нагоре

	// --- В. Извикване на първото ядро за запис ---
	writeKernel << <blocksPerGrid, threadsPerBlock >> > (d_data, N);

	// Забележка: Ядрата в един и същ CUDA поток (default stream) се изпълняват последователно,
	// така че readKernel автоматично ще изчака writeKernel да приключи.

	// --- Г. Извикване на второто ядро за четене и отпечатване ---
	readKernel << <blocksPerGrid, threadsPerBlock >> > (d_data, N);

	// Синхронизация: CPU изчаква GPU да приключи с ядрата и да изпразни буфера на printf
	cudaDeviceSynchronize();

	// --- Д. Освобождаване на заделената памет на GPU ---
	cudaFree(d_data);

	return 0;
}
