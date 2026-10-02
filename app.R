# Neudata Shiny app template
# Files in R/ are sourced automatically by Shiny (theme.R, mod_overview.R).

library(shiny)
library(bslib)

APP_NAME <- "Dashboard title"

ui <- page_navbar(
  title = neudata_brand(APP_NAME),
  window_title = paste(APP_NAME, "· Neudata"),
  theme = neudata_bs_theme(),
  navbar_options = navbar_options(bg = neudata_cols[["navy"]], theme = "dark"),
  fillable = TRUE,
  header = tags$head(
    tags$link(rel = "stylesheet", href = "neudata.css"),
    tags$link(rel = "icon", href = "neudata-logo.png")
  ),
  footer = neudata_footer(),

  nav_panel("Overview", icon = bsicons::bs_icon("speedometer2"), overview_ui("overview")),

  nav_panel(
    "About",
    icon = bsicons::bs_icon("info-circle"),
    card(
      card_header("About this dashboard"),
      p("Describe the purpose of the dashboard, the data sources, how often it is updated and who to contact."),
      p(
        "Built by ",
        tags$a(href = "https://www.neu-data.com", target = "_blank", "Neudata Consulting Ltd"),
        " — data science, biostatistics and research analytics."
      )
    )
  ),

  nav_spacer(),
  nav_item(tags$a(href = "https://www.neu-data.com", target = "_blank", bsicons::bs_icon("globe"), "neu-data.com"))
)

server <- function(input, output, session) {
  overview_server("overview")
}

shinyApp(ui, server)
