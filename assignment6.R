# Assignment #6 – Matrix Arithmetic in R
# Author: Diego Narvaez
# Date: 2025-10-05
# Description: Basic matrix arithmetic, diagonal matrices, and a custom block-structured matrix.

# -----------------------------
# 1) Matrix Addition & Subtraction
# -----------------------------
A <- matrix(c(2, 0, 1, 3), ncol = 2)
B <- matrix(c(5, 2, 4, -1), ncol = 2)

cat("A =\n"); print(A)
cat("\nB =\n"); print(B)

A_plus_B  <- A + B
A_minus_B <- A - B

cat("\nA + B =\n"); print(A_plus_B)
cat("\nA - B =\n"); print(A_minus_B)

# -----------------------------
# 2) Create a Diagonal Matrix
# -----------------------------
D <- diag(c(4, 1, 2, 3))
cat("\nD = diag(c(4,1,2,3)) =\n"); print(D)

# -----------------------------
# 3) Construct a Custom 5x5 Matrix
#    Target:
#         [,1] [,2] [,3] [,4] [,5]
#   [1,]    3    1    1    1    1
#   [2,]    2    3    0    0    0
#   [3,]    2    0    3    0    0
#   [4,]    2    0    0    3    0
#   [5,]    2    0    0    0    3
#
# Solution using diag() + rbind()/cbind():
custom_matrix <- rbind(
  c(3, rep(1, 4)),
  cbind(rep(2, 4), diag(3, 4))
)
cat("\nCustom 5x5 matrix =\n"); print(custom_matrix)

# (Alternative solution using diag() and indexing)
# alt <- matrix(0, 5, 5)
# diag(alt) <- 3
# alt[1, 2:5] <- 1
# alt[2:5, 1] <- 2
# print(alt)

# -----------------------------
# Notes for the blog:
# - Matrix addition/subtraction are element-wise.
# - diag(v) builds a diagonal matrix with v on the main diagonal.
# - The custom matrix is built by stacking a top row and
#   combining a left column with a 4x4 diagonal block.
