#' Publication Ready Theme for Plotly
#'
#' Optimized for publication (inspired by ggpubr).
#'
#' @param fig A plotly figure object
#' @param base_size Base font size in points (default: 12)
#' @param base_family Base font family (default: "Arial")
#'
#' @return A modified plotly figure with theme applied
#'
#' @export
theme_pubr_plotly <- function(fig, base_size = 12, base_family = "Arial") {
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
        linewidth = 1.5,
        mirror = FALSE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 4,
        showgrid = FALSE,
        zeroline = FALSE
      ),
      yaxis = list(
        tickfont = list(size = base_size),
        showline = TRUE,
        linecolor = "black",
        linewidth = 1.5,
        mirror = FALSE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 4,
        showgrid = TRUE,
        gridcolor = "rgba(0,0,0,0.08)",
        gridwidth = 0.5,
        zeroline = FALSE
      ),
      legend = list(
        bgcolor = "white",
        bordercolor = "black",
        borderwidth = 0.5,
        font = list(size = base_size - 1)
      )
    )
}
