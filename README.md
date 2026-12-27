# Practical Parallel Programming in C/C++
### An Introduction with Examples from Discrete Mathematics
*(Or What We Can Expect from Parallel Algorithms)*

**Authors:** Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dushan Bikov

> **Original Title (Bulgarian):** *Практическо паралелно програмирање на C/C++: Въведение с примери от дискретната математика (или какво можем да очакваме от паралелните алгоритми)*  
> **Автори:** Илия Буюклиев, Мария Пашинска-Гаджева, Душан Биков

---

## About This Repository
This repository contains the official source code, programming examples, and supplementary resources accompanying the book **"Practical Parallel Programming in C/C++: An Introduction with Examples from Discrete Mathematics"**.

## Repository Structure
The source code and resources are organized by the corresponding chapters in the book:

* `chapter-03-openmp/` – **Chapter 3:** OpenMP – Shared Memory Parallelism *(Глава 3. OpenMP – паралелизъм при споделена памет)*
* `chapter-04-mpi/` – **Chapter 4:** Message Passing Interface (MPI) *(Глава 4. Message Passing Interface (MPI))*
* `chapter-05-cuda/` – **Chapter 5:** Compute Unified Device Architecture (CUDA) *(Глава 5. Compute Unified Device Architecture (CUDA))*
* `resources/` – Input datasets, auxiliary files, and supplementary materials


## Code Examples

### Chapter 3: OpenMP – Shared Memory Parallelism

| Book Reference | File Name | Description |
| :--- | :--- | :--- |
| Code 3.1 | [`code_3.1.c`](chapter-03-openmp/code_3.1.c) | Combining directives, clauses, and functions in OpenMP |
| Code 3.2 | [`code_3.2.c`](chapter-03-openmp/code_3.2.c) | Divide-and-conquer example: recursive sum with OpenMP tasks |
| Code 3.3 | [`code_3.3.c`](chapter-03-openmp/code_3.3.c) | Variable scope management |

<details>
<summary><b>Описание на български (Глава 3. OpenMP – паралелизъм при споделена памет)</b></summary>
<br>

| Код в книгата | Име на файла | Описание |
| :--- | :--- | :--- |
| Програмен код 3.1 | [`code_3.1.c`](chapter-03-openmp/code_3.1.c) | Комбиниране на директиви, клаузи и функции в OpenMP |
| Програмен код 3.2 | [`code_3.2.c`](chapter-03-openmp/code_3.2.c) | Divide-and-conquer пример: рекурсивна сума с OpenMP tasks |
| Програмен код 3.3 | [`code_3.3.c`](chapter-03-openmp/code_3.3.c) | Управление на обхвата на променливите |

</details>

---

### Chapter 4: Message Passing Interface (MPI)

| Book Reference | File Name | Description |
| :--- | :--- | :--- |
| Code 4.1 | [`code_4.1.c`](chapter-04-mpi/code_4.1.c) | Task distribution by process rank (SPMD model in MPI) |
| Code 4.2 | [`code_4.2.c`](chapter-04-mpi/code_4.2.c) | Parallel array processing via data partitioning by rank in MPI |
| Code 4.3 | [`code_4.3.c`](chapter-04-mpi/code_4.3.c) | Dynamic task distribution using the Master-Worker strategy |

<details>
<summary><b>Описание на български (Глава 4. Message Passing Interface (MPI))</b></summary>
<br>

| Код в книгата | Име на файла | Описание |
| :--- | :--- | :--- |
| Програмен код 4.1 | [`code_4.1.c`](chapter-04-mpi/code_4.1.c) | Разпределяне на задачи според ранга на процеса (SPMD модел в MPI) |
| Програмен код 4.2 | [`code_4.2.c`](chapter-04-mpi/code_4.2.c) | Паралелна обработка на масив чрез разделяне на данните по ранг в MPI |
| Програмен код 4.3 | [`code_4.3.c`](chapter-04-mpi/code_4.3.c) | Динамично разпределяне на задачи чрез стратегията Master-Worker |

</details>

---

### Chapter 5: Compute Unified Device Architecture (CUDA)

| Book Reference | File Name | Description |
| :--- | :--- | :--- |
| Code 5.1 | [`code_5.1.cu`](chapter-05-cuda/code_5.1.cu) | Global thread index calculation in CUDA |
| Code 5.2 | [`code_5.2.cu`](chapter-05-cuda/code_5.2.cu) | Using different types of memory in CUDA |
| Code 5.3 | [`code_5.3.cu`](chapter-05-cuda/code_5.3.cu) | Inter-block communication in CUDA |
| Code 5.4 | [`code_5.4.cu`](chapter-05-cuda/code_5.4.cu) | Vector addition in CUDA |
| Code 5.5 | [`code_5.5.cu`](chapter-05-cuda/code_5.5.cu) | Computation with FP16 (`__half`) in CUDA |
| Code 5.6 | [`code_5.6.cpp`](chapter-05-cuda/code_5.6.cpp) | Computation with `int8_t` |
| Code 5.7 | [`code_5.7.cu`](chapter-05-cuda/code_5.7.cu) | Computation with DP4A (integer dot-product) in CUDA |

<details>
<summary><b>Описание на български (Глава 5. Compute Unified Device Architecture (CUDA))</b></summary>
<br>

| Код в книгата | Име на файла | Описание |
| :--- | :--- | :--- |
| Програмен код 5.1 | [`code_5.1.cu`](chapter-05-cuda/code_5.1.cu) | Изчисление на глобален индекс |
| Програмен код 5.2 | [`code_5.2.cu`](chapter-05-cuda/code_5.2.cu) | Използване на различни типове памет |
| Програмен код 5.3 | [`code_5.3.cu`](chapter-05-cuda/code_5.3.cu) | Комуникация между блокове |
| Програмен код 5.4 | [`code_5.4.cu`](chapter-05-cuda/code_5.4.cu) | Събиране на вектори |
| Програмен код 5.5 | [`code_5.5.cu`](chapter-05-cuda/code_5.5.cu) | Изчисление с FP16 (`__half`) |
| Програмен код 5.6 | [`code_5.6.cpp`](chapter-05-cuda/code_5.6.cpp) | Изчисление с `int8_t` |
| Програмен код 5.7 | [`code_5.7.cu`](chapter-05-cuda/code_5.7.cu) | Изчисление с DP4A (integer dot-product) |

</details>

---

## Requirements & Compilation
To compile and run the examples in this repository, you will need:
* **OpenMP:** A C/C++ compiler with OpenMP support (e.g., `gcc`/`g++`, `clang`, or MSVC)
* **MPI:** An MPI implementation (e.g., Open MPI, MPICH, or MS-MPI)
* **CUDA:** NVIDIA CUDA Toolkit (`nvcc`) and a CUDA-capable GPU

### Example Compilation Commands
```bash
# Chapter 3: OpenMP
g++ -O3 -fopenmp example_omp.cpp -o example_omp
./example_omp

# Chapter 4: MPI
mpic++ -O3 example_mpi.cpp -o example_mpi
mpirun -np 4 ./example_mpi

# Chapter 5: CUDA
nvcc -O3 example_cuda.cu -o example_cuda
./example_cuda
```

## Citation
If you use the code or concepts from this book in your research or coursework, please cite:

```bibtex
@book{bouyukliev_parallel_cpp,
  author    = {Bouyukliev, Iliya and Pashinska-Gadzheva, Mariya and Bikov, Dushan},
  title     = {Practical Parallel Programming in C/C++: An Introduction with Examples from Discrete Mathematics},
  year      = {2026}
}
```
