#' Compute K-means clusters
#'
#' @param data A numeric data frame or matrix
#' @param centers Number of clusters (default 3)
#' @return A kmeans object
#' @export
compute_clusters <- function(data, centers = 3) {
  kmeans(data, centers = centers)
}
