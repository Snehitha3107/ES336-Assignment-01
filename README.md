# ES336-Assignment-01

This repository contains the solution for ES336 Assignment-01, which analyzes
the effect of programming language choice and compiler optimizations on the
execution time of matrix multiplication.

## Overview
Matrix multiplication of size N × N (N = 1024) was implemented in C, Python,
and NumPy. The C implementation was compiled using different optimization
levels (-O0, -O2, and -O3) to study their impact on performance.

## Key Observations
- The C implementation compiled with -O0 showed the highest execution time.
- Using -O2 and -O3 significantly reduced execution time due to compiler
  optimizations.
- The pure Python nested-loop implementation was significantly slower due to
  interpreter overhead.
- The NumPy implementation was the fastest as it uses optimized native BLAS
  libraries.

## Timing Method
All execution times were measured using PowerShell Measure-Command.

For detailed analysis, results, and discussion, please refer to the report
included in the `report/` directory.
