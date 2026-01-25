# ES336 Assignment 01  
## Matrix Multiplication Performance Analysis

### Name  
Snehitha Rao

---

## 1. Objective

The objective of this assignment is to study the effect of programming language
choice and compiler optimizations on the execution time of matrix
multiplication. Implementations in C, Python, and NumPy are compared, along
with the impact of different compiler optimization levels.

---

## 2. Experimental Setup

- Matrix size: N = 1024  
- Operating System: Windows  
- Compiler: gcc  
- Programming Languages: C, Python  
- Python Library: NumPy  
- Timing Method: PowerShell Measure-Command  

---

## 3. C Implementation (Nested Loops)

Matrix multiplication was implemented in C using three nested loops. The
program multiplies two N × N matrices and stores the result in a third matrix.
No timing code was included inside the C program.

Execution time was measured externally using PowerShell Measure-Command.

---

### 3.1 Effect of Compiler Optimizations

The C program was compiled using different optimization levels to analyze their
impact on execution time.

| Optimization Level | Execution Time (seconds) |
|-------------------|-------------------------|
| -O0               | 6.80                    |
| -O2               | 1.92                    |
| -O3               | 1.79                    |

Compiler optimizations significantly reduce execution time by decreasing
instruction count, improving register usage, and applying loop and instruction
scheduling optimizations. The -O3 level achieved the best performance.

---

## 4. Python Implementation (Nested Loops)

Matrix multiplication was implemented in Python using three nested loops.
Execution time was measured using the Python time module along with PowerShell
Measure-Command.

For N = 1024, the Python nested-loop implementation required approximately
452.9 seconds (~7.5 minutes) to complete. This highlights the performance
overhead of interpreted execution and the absence of low-level optimizations
in pure Python for computationally intensive tasks.

---

## 5. NumPy Implementation

Matrix multiplication was performed using NumPy’s optimized matrix
multiplication operation, which internally uses native BLAS libraries.

| Implementation | Execution Time (seconds) |
|---------------|-------------------------|
| NumPy         | 7.68                    |

NumPy achieves significantly better performance than pure Python by leveraging
optimized C routines, vectorization, and efficient memory access patterns.

---

## 6. Comparison and Observations

- The C implementation performs significantly better than the pure Python
  implementation due to compilation and static typing.
- Compiler optimizations (-O2 and -O3) greatly improve C performance compared
  to unoptimized code.
- The pure Python nested-loop implementation is extremely slow for large
  matrix sizes.
- NumPy outperforms both C and Python loop implementations by utilizing
  optimized low-level libraries.

---

## 7. Conclusion

This experiment demonstrates the importance of selecting appropriate
programming languages and compiler optimizations for computationally intensive
tasks. While Python offers ease of programming, it is inefficient for large
numerical computations when implemented using nested loops. C with compiler
optimizations and NumPy provide significantly better performance for matrix
multiplication.

---

## 8. Notes

All execution times were measured using PowerShell Measure-Command.
