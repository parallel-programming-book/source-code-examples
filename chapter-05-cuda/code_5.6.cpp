/************************************************************************
 *                                                                      *
 * Book:     Practical Parallel Programming in C/C++                    *
 *           (Практическо паралелно програмиране на C/C++)              *
 * Authors:  Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov   *
 *                                                                      *
 * Code:     Code 5.6 (Програмен код 5.6)                               *
 * Purpose:  Computation with int8_t                                    *
 *                                                                      *
 * Compile:  g++ -O3 code_5.6.cpp -o code_5.6                           *
 * Run:      ./code_5.6                                                 *
 *                                                                      *
 ************************************************************************/

#include <iostream>
#include <cstdint>

// Функция за умножение на вектори в INT8 прецизност
void multiplyVectors(const int8_t* a, const int8_t* b, int8_t* c, int n) {
	// Елементно умножение на два вектора с 8-битови цели числа със знак
	for (int i = 0; i < n; ++i) {
		// Преобразуване към int преди умножението, за да се избегне междинно препълване
		int temp = static_cast<int>(a[i])* static_cast<int>(b[i]);
		// Преобразуване на резултата обратно към 8-битов тип (int8_t)
		c[i] = static_cast<int8_t>(temp);
	}
}

int main() {
	const int N = 1024;

	// --- А. Заделяне на динамична памет за векторите ---
	int8_t* a = new int8_t[N];
	int8_t* b = new int8_t[N];
	int8_t* c = new int8_t[N];

	// --- Б. Инициализация на данни ---
	// Стойностите на int8_t са в диапазона от -128 до 127
	for (int i = 0; i < N; ++i) {
		a[i] = static_cast<int8_t>(2);         // Примерна стойност: 2
		b[i] = static_cast<int8_t>(i % 50);    // Примерни стойности от 0 до 49 (за да не надвишат 127 при умножение)
	}

	// --- В. Извикване на функцията за умножение ---
	multiplyVectors(a, b, c, N);

	// --- Г. Отпечатване на първите 5 резултата за проверка ---
	// Използваме static_cast<int>, защото std::cout третира int8_t като символ (char)
	std::cout << "First 5 results (INT8 multiplication):" << std::endl;
	for (int i = 0; i < 5; ++i) {
		std::cout << "c[" << i << "] = " << static_cast<int>(c[i]) << std::endl;
	}

	// --- Д. Освобождаване на памет ---
	delete[] a;
	delete[] b;
	delete[] c;

	return 0;
}
