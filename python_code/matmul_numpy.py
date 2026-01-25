import numpy as np
import time

N = 1024

A = np.random.randint(0, 10, (N, N))
B = np.random.randint(0, 10, (N, N))

start = time.time()
C = A @ B
end = time.time()

print("NumPy execution time:", end - start, "seconds")
