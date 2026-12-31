
# Project 01: Mini AI Matrix Multiplication Accelerator
# Phase 2: Golden Reference Model
# Author: Ryan Roque

def matrix_multiply(A, B):
    C = [[0, 0], [0, 0]]

    for i in range(2):
        for j in range(2):
            for k in range(2):
                C[i][j] += A[i][k] * B[k][j]

    return C


A = [[1, 2],
     [3, 4]]

B = [[5, 6],
     [7, 8]]

C = matrix_multiply(A, B)

print("Matrix A:")
for row in A:
    print(row)

print("\nMatrix B:")
for row in B:
    print(row)

print("\nResult Matrix C:")
for row in C:
    print(row)

assert C == [[19, 22], [43, 50]]

print("\nPASS: Matrix multiplication verified.")

# Additional verification tests

test_cases = [
    (
        "Zero matrix",
        [[0, 0], [0, 0]],
        [[5, 6], [7, 8]],
        [[0, 0], [0, 0]]
    ),
    (
        "Identity matrix",
        [[1, 0], [0, 1]],
        [[5, 6], [7, 8]],
        [[5, 6], [7, 8]]
    ),
    (
        "Maximum input values",
        [[15, 15], [15, 15]],
        [[15, 15], [15, 15]],
        [[450, 450], [450, 450]]
    ),
    (
        "Mixed input values",
        [[2, 3], [4, 5]],
        [[6, 7], [8, 9]],
        [[36, 41], [64, 73]]
    )
]

print("\nAdditional Verification Tests:")

for name, A, B, expected in test_cases:
    result = matrix_multiply(A, B)
    assert result == expected, f"FAIL: {name}"
    print(f"PASS: {name}")

print("\nALL 5 TESTS PASSED.")

# Generate hardware verification test vectors

from pathlib import Path
import random

random.seed(42)

output_file = (
    Path(__file__).resolve().parent.parent
    / "simulation"
    / "matrix_test_vectors.txt"
)

number_of_tests = 100

with open(output_file, "w") as file:
    for _ in range(number_of_tests):

        A = [[random.randint(0, 15) for _ in range(2)]
             for _ in range(2)]

        B = [[random.randint(0, 15) for _ in range(2)]
             for _ in range(2)]

        C = matrix_multiply(A, B)

        values = A[0] + A[1] + B[0] + B[1] + C[0] + C[1]

        file.write(" ".join(map(str, values)) + "\n")

print(f"\nGenerated {number_of_tests} hardware test vectors.")
print(f"Saved to: {output_file}")
