diagonal_matrix = matrix(c(1, NA, 1,
                           NA, 0, NA,
                           1, NA, 1),
                         3, 3,
                         byrow = TRUE)

r1 = comat:::create_neighborhood(diagonal_matrix)
t1 = structure(c(-1L, -1L, 1L, 1L, -1L, 1L, -1L, 1L),
               .Dim = c(4L, 2L))

expect_equivalent(r1, t1)

x = matrix(c(1, 1, 2, 2), nrow = 2)
right = matrix(c(0, 1), nrow = 1)
below = matrix(c(0, 1), ncol = 1)
expect_equal(unname(get_coma(x, right)), matrix(c(0L, 0L, 2L, 0L), 2))
expect_equal(unname(get_coma(x, below)), diag(2))

expect_error(get_coma(x, 6), "must be 4, 8")
expect_error(get_coma(x, matrix(1, 2, 2)), "focal cell")
