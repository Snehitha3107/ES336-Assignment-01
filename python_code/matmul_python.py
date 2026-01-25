import time

N = 1024

A = [[i + j for j in range(N)] for i in range(N)]
B = [[i - j for j in range(N)] for i in range(N)]
C = [[0 for _ in range(N)] for _ in range(N)]

start = time.time()

for i in range(N):
    for j in range(N):
        for k in range(N):
            C[i][j] += A[i][k] * B[k][j]

end = time.time()

print("Execution time:", end - start, "seconds")
