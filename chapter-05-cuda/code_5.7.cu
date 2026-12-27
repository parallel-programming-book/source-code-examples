/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.7 (Програмен код 5.7)                               *
 * Purpose:  Computation with DP4A (integer dot-product) in CUDA        *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.7.cu -o code_5.7                           *
 * Run:      ./code_5.7                                                 *
 *                                                                      *
 ************************************************************************/

#include <cuda_runtime.h>
#include <iostream>
#include <cstdint>

// 1. CUDA кернел с използване на DP4A инструкция
// (4 signed INT8 умножения с INT32 акумулация в една операция)
__global__ void dotProductINT8(
	const int8_t* a, const int8_t* b, int* result, int n) {

	// Глобален индекс на нишката
	int idx = blockIdx.x * blockDim.x + threadIdx.x;

	// Всяка нишка обработва по четири елемента (int8)
	int i = idx * 4;

	// Проверка на границите, за да не се излезе извън масива
	if (i + 3 < n) {
		// Четири последователни INT8 стойности се зареждат като един 32-битов операнд (int)
		int a_packed = *reinterpret_cast<const int*>(&a[i]);
		int b_packed = *reinterpret_cast<const int*>(&b[i]);

		// DP4A: a0*b0 + a1*b1 + a2*b2 + a3*b3 + acc (където acc = 0)
		result[idx] = __dp4a(a_packed, b_packed, 0);
	}
}

// 2. Главна функция — изпълнява се на хоста (CPU)
int main() {
	const int N = 1024; // Общ брой 8-битови елементи (трябва да е кратен на 4)

	// --- А. Заделяне на памет на хоста (CPU) ---
	int8_t* h_a = new int8_t[N];
	int8_t* h_b = new int8_t[N];
	int* h_result = new int[N / 4]; // Резултатният масив е 4 пъти по-малък

	// --- Б. Инициализация на входните данни ---
	for (int i = 0; i < N; ++i) {
		h_a[i] = 1; // Всички елементи на a са 1
		h_b[i] = 2; // Всички елементи на b са 2
	}

	// --- В. Заделяне на глобална памет на устройството (GPU) ---
	int8_t* d_a = nullptr, * d_b = nullptr;
	int* d_result = nullptr;

	cudaMalloc(&d_a, N * sizeof(int8_t));
	cudaMalloc(&d_b, N * sizeof(int8_t));
	cudaMalloc(&d_result, (N / 4) * sizeof(int));

	// --- Г. Копиране на входните данни от Host към Device ---
	cudaMemcpy(d_a, h_a, N * sizeof(int8_t), cudaMemcpyHostToDevice);
	cudaMemcpy(d_b, h_b, N * sizeof(int8_t), cudaMemcpyHostToDevice);

	// --- Д. Конфигурация и стартиране на CUDA кернела ---
	int threads = 256; // Брой нишки в един блок
	int blocks = (N / 4 + threads - 1) / threads; // Брой блокове (за N/4 паралелни задачи)

	dotProductINT8 << <blocks, threads >> > (d_a, d_b, d_result, N);

	// Синхронизация: CPU изчаква GPU да приключи с изчисленията
	cudaDeviceSynchronize();

	// --- Е. Копиране на резултатите обратно от Device към Host ---
	cudaMemcpy(h_result, d_result, (N / 4) * sizeof(int), cudaMemcpyDeviceToHost);

	// --- Ж. Проверка на част от резултатите ---
	// Очакван резултат за всяка четворка: (1*2) + (1*2) + (1*2) + (1*2) = 8
	std::cout << "First 5 partial dot products (DP4A):" << std::endl;
	for (int i = 0; i < 5; ++i) {
		std::cout << "result[" << i << "] = " << h_result[i] << std::endl;
	}

	// --- З. Освобождаване на заделената памет ---
	delete[] h_a;
	delete[] h_b;
	delete[] h_result;

	cudaFree(d_a);
	cudaFree(d_b);
	cudaFree(d_result);

	return 0;
}
