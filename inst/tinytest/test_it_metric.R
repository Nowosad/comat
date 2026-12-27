stripes = matrix(c(1, 1, 2, 2), nrow = 2)
checkerboard = matrix(c(1, 2, 2, 1), nrow = 2)
homogeneous = matrix(1, nrow = 2, ncol = 2)

expect_equal(it_metric(get_coma(stripes), "relmutinf"), 0)
expect_equal(it_metric(get_coma(checkerboard), "relmutinf"), 1)
expect_equal(it_metric(get_coma(homogeneous), "relmutinf"), 1)

m = get_coma(checkerboard)
expect_error(comat:::rcpp_condent(m, "log2", FALSE), "ordered = TRUE")
for (metric in c("condent", "mutinf", "relmutinf")){
  expect_error(it_metric(m, metric, ordered = FALSE), "ordered = TRUE")
}
expect_equal(it_metric(m, "ent", ordered = FALSE), 1)
expect_equal(it_metric(m, "joinent", ordered = FALSE), 0)

# Rightward pairs are 1 -> 1 and 1 -> 2.
right = matrix(c(0, 1), nrow = 1)
m = get_coma(matrix(c(1, 1, 2), nrow = 1), neighbourhood = right)
expect_equal(it_metric(m, "condent"), 1)
expect_equal(it_metric(m, "mutinf"), 0)
expect_equal(it_metric(m, "relmutinf"), 0)
