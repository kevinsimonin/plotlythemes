#' Black and White Theme for Plotly
#'
#' A black and white theme with gridlines and a border around the plot.
#'
#' @param fig A plotly figure object
#' @param base_size Base font size in points (default: 12)
#' @param base_family Base font family (default: "Arial")
#'
#' @return A modified plotly figure with theme applied
#'
#' @examples
#' fig <- plot_ly(mtcars, x = ~wt, y = ~mpg)
#' fig %>% theme_bw_plotly()
#'
#' @export
theme_bw_plotly <- function(fig, base_size = 12, base_family = "Arial") {
  fig %>%
    layout(
      plot_bgcolor = "white",
      paper_bgcolor = "white",
      font = list(
        family = base_family,
        size = base_size,
        color = "black"
      ),
      xaxis = list(
        tickfont = list(size = base_size),
        showline = TRUE,
        linecolor = "black",
        linewidth = 1,
        mirror = TRUE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 5,
        showgrid = TRUE,
        gridcolor = "rgba(0,0,0,0.15)",
        gridwidth = 0.5,
        zeroline = FALSE
      ),
      yaxis = list(
        tickfont = list(size = base_size),
        showline = TRUE,
        linecolor = "black",
        linewidth = 1,
        mirror = TRUE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 5,
        showgrid = TRUE,
        gridcolor = "rgba(0,0,0,0.15)",
        gridwidth = 0.5,
        zeroline = FALSE
      ),
      legend = list(
        bgcolor = "white",
        bordercolor = "black",
        borderwidth = 1,
        font = list(size = base_size - 1)
      )
    )
}