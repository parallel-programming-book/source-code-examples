# Practical Parallel Programming in C/C++
### An Introduction with Examples from Discrete Mathematics
*(Or What We Can Expect from Parallel Algorithms)*

**Authors:** Iliya Bouyukliev, Mariya Pashinska-Gadzheva, Dusan Bikov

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
  author    = {Bouyukliev, Iliya and Pashinska-Gadzheva, Mariya and Bikov, Dusan},
  title     = {Practical Parallel Programming in C/C++: An Introduction with Examples from Discrete Mathematics},
  year      = {2026}
}
```
