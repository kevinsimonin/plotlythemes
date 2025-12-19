#' Minimal Theme for Plotly
#'
#' Modern, clean design with subtle gridlines.
#'
#' @param fig A plotly figure object
#' @param base_size Base font size in points (default: 12)
#' @param base_family Base font family (default: "Arial")
#'
#' @return A modified plotly figure with theme applied
#'
#' @export
theme_minimal_plotly <- function(fig, base_size = 12, base_family = "Arial") {
  fig %>%
    layout(
      plot_bgcolor = "white",
      paper_bgcolor = "white",
      font = list(
        family = base_family,
        size = base_size,
        color = "#333333"
      ),
      xaxis = list(
        tickfont = list(size = base_size),
        showline = FALSE,
        ticks = "",
        showgrid = TRUE,
        gridcolor = "rgba(0,0,0,0.1)",
        gridwidth = 0.5,
        zeroline = FALSE
      ),
      yaxis = list(
        tickfont = list(size = base_size),
        showline = FALSE,
        ticks = "",
        showgrid = TRUE,
        gridcolor = "rgba(0,0,0,0.1)",
        gridwidth = 0.5,
        zeroline = FALSE
      ),
      legend = list(
        bgcolor = "rgba(255,255,255,0)",
        bordercolor = "rgba(0,0,0,0)",
        font = list(size = base_size - 1)
      )
    )
}