#' Classic Theme for Plotly
#'
#' A theme with visible axes and no gridlines. This is one 
#' of the most popular journal themes.
#'
#' @param fig A plotly figure object
#' @param base_size Base font size in points (default: 12)
#' @param base_family Base font family (default: "Arial")
#'
#' @return A modified plotly figure with theme applied
#'
#' @details
#' This theme features:
#' \itemize{
#'   \item White background
#'   \item Black axis lines without box
#'   \item No gridlines
#'   \item Outside tick marks
#'   \item Clean, minimal legend
#' }
#'
#' @examples
#' library(plotly)
#' 
#' # Basic usage
#' fig <- plot_ly(iris, x = ~Sepal.Length, y = ~Sepal.Width)
#' fig %>% theme_classic_plotly()
#' 
#' # With custom font size
#' fig %>% theme_classic_plotly(base_size = 14)
#' 
#' # Add titles after theme
#' fig %>%
#'   theme_classic_plotly() %>%
#'   layout(
#'     xaxis = list(title = "Sepal Length (cm)"),
#'     yaxis = list(title = "Sepal Width (cm)")
#'   )
#'
#' @export
theme_classic_plotly <- function(fig, base_size = 12, base_family = "Arial") {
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
        ticklen = 5,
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
        ticklen = 5,
        showgrid = FALSE,
        zeroline = FALSE
      ),
      legend = list(
        bgcolor = "rgba(255,255,255,0)",
        bordercolor = "rgba(0,0,0,0)",
        font = list(size = base_size - 1)
      )
    )
}
