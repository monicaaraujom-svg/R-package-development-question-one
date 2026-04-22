
test_that("Mean works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_mean(x), 3.3)
})

test_that("Median works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_median(x), 4.5)
})

test_that("Mode works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_mode(x), 5)
})

test_that("Q1 works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_q1(x), 2.5)
})

test_that("Q1 works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_q1(x), 5.5)
})

test_that("QR works correctly", {
  x <- c(1, 2, 2, 3, 4, 5, 5, 5, 6, 10)
  expect_equal(calc_iqr(x), 3)
})


