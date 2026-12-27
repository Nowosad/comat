stripes = matrix(c(1, 1, 2, 2), nrow = 2)
checkerboard = matrix(c(1, 2, 2, 1), nrow = 2)
homogeneous = matrix(1, nrow = 2, ncol = 2)

expect_equal(it_metric(get_coma(stripes), "relmutinf"), 0)
expect_equal(it_metric(get_coma(checkerboard), "relmutinf"), 1)
expect_equal(it_metric(get_coma(homogeneous), "relmutinf"), 1)
