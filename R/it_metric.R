#' Calculates an Information Theory-based metric
#'
#' Calculates a selected Information Theory-based metric based on a provided co-occurrence matrix
#'
#' @param x A matrix - an output of the [get_coma()] function
#' @param metric One of the following: "ent" (Marginal entropy), "joinent" (Joint entropy), "condent" (Conditional entropy), "mutinf" (Mutual information), or "relmutinf" (Relative mutual information)
#' @param base The unit in which entropy is measured.
#' The default is "log2", which compute entropy in "bits".
#' "log" and "log10" can be also used.
#' @param ordered Whether to distinguish a pair from its reverse (default `TRUE`).
#' With `FALSE`, `"joinent"` measures the entropy of unordered pairs.
#' This setting has no effect on `"ent"`.
#' All other metrics require `ordered = TRUE`.
#'
#' @return A single numeric value.
#' By convention, `"relmutinf"` returns 1 when marginal entropy is zero.
#' @export
#'
#' @references
#' Nowosad J., TF Stepinski. 2019. Information theory as a consistent framework
#' for quantification and classification of landscape patterns. https://doi.org/10.1007/s10980-019-00830-x
#'
#' @examples
#' library(comat)
#' data(raster_x, package = "comat")
#'
#' com = get_coma(raster_x)
#' com
#'
#' it_metric(com, metric = "ent")
#' it_metric(com, metric = "joinent")
#' it_metric(com, metric = "condent")
#' it_metric(com, metric = "mutinf")
#' it_metric(com, metric = "relmutinf")
it_metric = function(x, metric, base = "log2", ordered = TRUE){
  if (!ordered && metric %in% c("condent", "mutinf", "relmutinf")){
    stop("Use ordered = TRUE for '", metric, "'.", call. = FALSE)
  }

  if (metric == "ent"){
    result = rcpp_ent(x, base = base)
  } else if (metric == "joinent"){
    result = rcpp_joinent(x, base = base, ordered = ordered)
  } else if (metric == "condent"){
    result = rcpp_condent(x, base = base, ordered = ordered)
  } else if (metric == "mutinf"){
    result = rcpp_mutinf(x, base = base, ordered = ordered)
  } else if (metric == "relmutinf"){
    result = rcpp_relmutinf(x, base = base, ordered = ordered)
  } else{
    stop("The 'metric' argument should one of the following: 'ent', 'joinent', 'condent', 'mutinf', or 'relmutinf'", call. = FALSE)
  }
  return(result)
}
