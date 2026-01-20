# ES336 Assignment 01
## Matrix Multiplication Performance Analysis

### Name
Snehitha Rao

---

## 1. Objective
The objective of this assignment is to study the effect of programming language choice and compiler optimizations on the execution time of matrix multiplication. Implementations in C, Python, and NumPy are compared, along with the effect of different compiler optimization levels.

---

## 2. Experimental Setup
- Matrix size: N = 512
- System: Windows OS
- Compiler: gcc
- Programming Languages: C, Python
- Python Library: NumPy

---

## 3. C Implementation (Nested Loops)
Matrix multiplication was implemented in C using three nested loops. Execution time was measured using the `clock()` function.

### 3.1 Effect of Compiler Optimizations

| Optimization Level | Execution Time (seconds) |
|-------------------|-------------------------|
| -O0               | 0.627                   |
| -O2               | 0.160                   |
| -O3               | 0.154                   |

Compiler optimizations significantly reduce execution time. Higher optimization levels reduce instruction count, improve register usage, and enable loop optimizations.

---

## 4. Python Implementation (Nested Loops)
Matrix multiplication was implemented in Python using three nested loops. Execution time was measured using the `time` module.

| Implementation | Execution Time (seconds) |
|---------------|-------------------------|
| Python Loops  | 46.83                   |

The Python implementation is much slower than C due to interpreter overhead and dynamic typing.

---

## 5. NumPy Implementation
Matrix multiplication was performed using NumPy’s optimized matrix multiplication routine.

| Implementation | Execution Time (seconds) |
|---------------|-------------------------|
| NumPy         | 0.095                   |

NumPy is significantly faster because it uses optimized C/BLAS libraries and vectorized operations.

---

## 6. Comparison and Observations
- C performs significantly better than Python due to compilation and static typing.
- Compiler optimizations greatly improve C performance.
- NumPy outperforms both C and Python loop implementations by using optimized low-level libraries.

---

## 7. Conclusion
This experiment demonstrates the importance of choosing efficient programming languages and compiler optimizations for computationally intensive tasks. While Python offers ease of programming, C and NumPy provide much better performance for matrix multiplication.

---
