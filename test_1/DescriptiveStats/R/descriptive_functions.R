#' Calculate Arithmetic Mean
#'
#' @param x A numeric vector
#' @return Mean value
#' @export

calc_mean <- function(x) {
  if (!is.numeric(x)) stop("Input must be a numeric vector.")
  x <- x[!is.na(x)]
  if (length(x) == 0) return(NA_real_)
  sum(x) / length(x)
}

#' Calculate median
#'
#' @param x A numeric vector.
#' @return A numeric value representing the median.
# '@return Median value
#' @export
calc_median <- function(x) {
  if (!is.numeric(x)) stop("Input must be numeric")
  if (length(x) == 0) stop("Input vector must not be empty")
  median(x, na.rm = TRUE)
}

#' Calculate Mode
#'
#' @param x A numeric vector.
#' @return Mode value
#' @export
calc_mode <- function(x) {
  if (!is.numeric(x)) stop("Input must be numeric")
  x <- x[!is.na(x)]
  if (length(x) == 0) return(NA_real_)

  freq <- table(x)
  max_freq <- max(freq)

  if (max_freq == 1) return(NA_real_)

  as.numeric(names(freq[freq == max_freq]))
}

#' Calculate Q1
#' @param x A numeric vector.
#' @return Q1 value
#' @export
calc_q1 <- function(x) {
  if (!is.numeric(x)) stop("Input must be numeric")
  x <- x[!is.na(x)]
  if (length(x) == 0) return(NA_real_)
  as.numeric(quantile(x, 0.25))
}

#' Calculate Q3
#' @param x A numeric vector.
#' @return Q3 value
#' @export
calc_q3 <- function(x) {
  if (!is.numeric(x)) stop("Input must be numeric")
  x <- x[!is.na(x)]
  if (length(x) == 0) return(NA_real_)
  as.numeric(quantile(x, 0.75))
}

#' Calculate interquartile range (IQR)
#'
#' @return Interquartile range.
#' @export

calc_iqr <- function(x) {
  q3 <- calc_q3(x)
  q1 <- calc_q1(x)
  if (is.na(q1) || is.na(q3)) return(NA_real_)
  q3 - q1
}

