# Chisqor Shiny app template
# Files in R/ are sourced automatically by Shiny (theme.R, mod_overview.R).

library(shiny)
library(bslib)

APP_NAME <- "Dashboard title"

ui <- page_navbar(
  title = chisqor_brand(APP_NAME),
  window_title = paste(APP_NAME, "· Chisqor"),
  theme = chisqor_bs_theme(),
  navbar_options = navbar_options(bg = chisqor_cols[["navy"]], theme = "dark"),
  fillable = TRUE,
  header = tags$head(
    tags$link(rel = "stylesheet", href = "chisqor.css"),
    tags$link(rel = "icon", href = "chisqor-logo.png")
  ),
  footer = chisqor_footer(),

  nav_panel("Overview", icon = bsicons::bs_icon("speedometer2"), overview_ui("overview")),

  nav_panel(
    "About",
    icon = bsicons::bs_icon("info-circle"),
    card(
      card_header("About this dashboard"),
      p("Describe the purpose of the dashboard, the data sources, how often it is updated and who to contact."),
      p(
        "Built by ",
        tags$a(href = "https://chisqor.com", target = "_blank", "Chisqor Consulting Ltd"),
        " — data science, biostatistics and research analytics."
      )
    )
  ),

  nav_spacer(),
  nav_item(tags$a(href = "https://chisqor.com", target = "_blank", bsicons::bs_icon("globe"), "chisqor.com"))
)

server <- function(input, output, session) {
  overview_server("overview")
}

shinyApp(ui, server)
