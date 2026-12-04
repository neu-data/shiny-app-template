# Chisqor brand theme for Shiny (bslib) and ggplot2
# Palette sampled from the Chisqor logo — see https://github.com/neu-data/.github/blob/main/BRAND.md

chisqor_cols <- c(
  teal       = "#055F56",
  blue       = "#0B376C",
  navy       = "#04242F",
  teal_light = "#5FA39B",
  blue_light = "#6C8DB8",
  grey       = "#8A99A3",
  mist       = "#EAF2F5"
)

chisqor_bs_theme <- function() {
  bslib::bs_theme(
    version = 5,
    primary = chisqor_cols[["teal"]],
    secondary = chisqor_cols[["blue"]],
    info = chisqor_cols[["blue"]],
    success = chisqor_cols[["teal"]],
    fg = "#1F2D33",
    bg = "#FFFFFF",
    base_font = bslib::font_collection("Segoe UI", "Roboto", "Helvetica Neue", "Arial", "sans-serif"),
    heading_font = bslib::font_collection("Segoe UI", "Roboto", "Helvetica Neue", "Arial", "sans-serif"),
    "navbar-bg" = chisqor_cols[["navy"]],
    "link-color" = chisqor_cols[["blue"]],
    "headings-color" = chisqor_cols[["navy"]],
    "border-radius" = "0.5rem"
  )
}

theme_chisqor <- function(base_size = 13) {
  ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      plot.title       = ggplot2::element_text(face = "bold", colour = chisqor_cols[["navy"]]),
      plot.subtitle    = ggplot2::element_text(colour = chisqor_cols[["teal"]]),
      axis.title       = ggplot2::element_text(colour = chisqor_cols[["navy"]]),
      panel.grid.minor = ggplot2::element_blank(),
      legend.position  = "bottom"
    )
}

scale_colour_chisqor <- function(...) {
  ggplot2::scale_colour_manual(values = unname(chisqor_cols[1:6]), ...)
}

scale_fill_chisqor <- function(...) {
  ggplot2::scale_fill_manual(values = unname(chisqor_cols[1:6]), ...)
}

# Navbar brand: logo + app name
chisqor_brand <- function(app_name) {
  htmltools::tags$span(
    class = "chisqor-brand",
    htmltools::tags$img(src = "chisqor-logo.png", alt = "Chisqor"),
    htmltools::tags$span(class = "chisqor-app-name", app_name)
  )
}

chisqor_footer <- function() {
  htmltools::tags$footer(
    class = "chisqor-footer",
    htmltools::tags$span(
      htmltools::tags$strong("Chisqor Consulting Ltd"), " · ",
      htmltools::tags$em("Insight. Impact. Innovation.")
    ),
    htmltools::tags$span(
      htmltools::tags$a(href = "https://chisqor.com", target = "_blank", "chisqor.com"),
      " · ",
      htmltools::tags$a(href = "mailto:info@chisqor.com", "info@chisqor.com")
    )
  )
}
