#' Plot K-means clusters
#'
#' @param data A numeric data frame or matrix
#' @param kmeans_obj A kmeans object returned by compute_clusters()
#' @export
plot_clusters <- function(data, kmeans_obj) {
  palette(c("#E41A1C", "#377EB8", "#4DAF4A", "#984EA3",
            "#FF7F00", "#FFFF33", "#A65628", "#F781BF", "#999999"))
  plot(data, col = kmeans_obj$cluster, pch = 20, cex = 3)
  points(kmeans_obj$centers, pch = 4, cex = 4, lwd = 4)
}
