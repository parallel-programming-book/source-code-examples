/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.5 (Програмен код 5.5)                               *
 * Purpose:  Computation with FP16 (__half) in CUDA                     *
 *                                                                      *
 * Compile:  nvcc -O3 code_5.5.cu -o code_5.5                           *
 * Run:      ./code_5.5                                                 *
 *                                                                      *
 ************************************************************************/

#include <cuda_fp16.h>
#include <iostream>

// Функция за умножение на вектори в FP16 прецизност (на CPU)
void multiplyVectors(const __half* a, const __half* b, __half* c, int n) {
	// Елементно умножение на два вектора във FP16
	for (int i = 0; i < n; ++i) {
		// На CPU преобразуваме до float, умножаваме и връщаме в __half
		float res = __half2float(a[i]) * __half2float(b[i]);
		c[i] = __float2half(res);
	}
}

int main() {
	const int N = 1024;
	__half* a = new __half[N];
	__half* b = new __half[N];
	__half* c = new __half[N];

	// Инициализация на данни
	for (int i = 0; i < N; ++i) {
		a[i] = __float2half(2.0f);
		b[i] = __float2half((float)i);
	}

	// Извикване на функцията за умножение
	multiplyVectors(a, b, c, N);

	// Отпечатване на първите 5 резултата за проверка
	std::cout << "First 5 results:" << std::endl;
	for (int i = 0; i < 5; ++i) {
		std::cout << "c[" << i << "] = " << __half2float(c[i]) << std::endl;
	}

	// Освобождаване на памет
	delete[] a;
	delete[] b;
	delete[] c;

	return 0;
}
