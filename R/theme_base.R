#' Base R Graphics Style Theme for Plotly
#'
#' Traditional base R graphics aesthetic.
#'
#' @param fig A plotly figure object
#' @param base_size Base font size in points (default: 12)
#' @param base_family Base font family (default: "serif")
#'
#' @return A modified plotly figure with theme applied
#'
#' @export
theme_base_plotly <- function(fig, base_size = 12, base_family = "serif") {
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
        tickfont = list(size = base_size - 1),
        showline = TRUE,
        linecolor = "black",
        linewidth = 1,
        mirror = FALSE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 3,
        showgrid = FALSE,
        zeroline = FALSE
      ),
      yaxis = list(
        tickfont = list(size = base_size - 1),
        showline = TRUE,
        linecolor = "black",
        linewidth = 1,
        mirror = FALSE,
        ticks = "outside",
        tickcolor = "black",
        ticklen = 3,
        showgrid = FALSE,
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
