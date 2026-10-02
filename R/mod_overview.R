# Example module: KPI value boxes, a trend chart and a data table.
# Replace `airquality` with the project's data and adapt the outputs.

overview_ui <- function(id) {
  ns <- shiny::NS(id)

  bslib::layout_sidebar(
    sidebar = bslib::sidebar(
      title = "Filters",
      shiny::selectInput(
        ns("months"), "Month",
        choices = stats::setNames(5:9, month.name[5:9]),
        selected = 5:9, multiple = TRUE
      ),
      shiny::sliderInput(ns("temp"), "Temperature (°F)", min = 56, max = 97, value = c(56, 97)),
      shiny::helpText("Example data: New York air quality, May–September 1973.")
    ),
    bslib::layout_column_wrap(
      width = 1 / 3,
      fill = FALSE,
      bslib::value_box(
        title = "Mean ozone (ppb)",
        value = shiny::textOutput(ns("kpi_ozone")),
        showcase = bsicons::bs_icon("cloud-haze2"),
        theme = bslib::value_box_theme(bg = neudata_cols[["teal"]], fg = "#fff")
      ),
      bslib::value_box(
        title = "Mean temperature (°F)",
        value = shiny::textOutput(ns("kpi_temp")),
        showcase = bsicons::bs_icon("thermometer-half"),
        theme = bslib::value_box_theme(bg = neudata_cols[["blue"]], fg = "#fff")
      ),
      bslib::value_box(
        title = "Days observed",
        value = shiny::textOutput(ns("kpi_days")),
        showcase = bsicons::bs_icon("calendar3"),
        theme = bslib::value_box_theme(bg = neudata_cols[["navy"]], fg = "#fff")
      )
    ),
    bslib::layout_columns(
      col_widths = c(7, 5),
      bslib::card(
        full_screen = TRUE,
        bslib::card_header("Ozone vs temperature"),
        shiny::plotOutput(ns("plot"))
      ),
      bslib::card(
        full_screen = TRUE,
        bslib::card_header("Data"),
        DT::DTOutput(ns("table"))
      )
    )
  )
}

overview_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    filtered <- shiny::reactive({
      shiny::req(input$months)
      d <- airquality[airquality$Month %in% input$months &
        airquality$Temp >= input$temp[1] & airquality$Temp <= input$temp[2], ]
      d$MonthName <- factor(month.name[d$Month], levels = month.name[5:9])
      d
    })

    output$kpi_ozone <- shiny::renderText(format(round(mean(filtered()$Ozone, na.rm = TRUE), 1), nsmall = 1))
    output$kpi_temp <- shiny::renderText(format(round(mean(filtered()$Temp, na.rm = TRUE), 1), nsmall = 1))
    output$kpi_days <- shiny::renderText(nrow(filtered()))

    output$plot <- shiny::renderPlot({
      ggplot2::ggplot(filtered(), ggplot2::aes(Temp, Ozone, colour = MonthName)) +
        ggplot2::geom_point(size = 2.5, alpha = 0.8, na.rm = TRUE) +
        ggplot2::geom_smooth(
          ggplot2::aes(group = 1), method = "loess", formula = y ~ x,
          colour = neudata_cols[["navy"]], fill = neudata_cols[["mist"]], na.rm = TRUE
        ) +
        scale_colour_neudata(name = NULL) +
        ggplot2::labs(x = "Temperature (°F)", y = "Ozone (ppb)") +
        theme_neudata()
    }, res = 96)

    output$table <- DT::renderDT({
      DT::datatable(
        filtered()[, c("MonthName", "Day", "Ozone", "Temp", "Wind")],
        colnames = c("Month", "Day", "Ozone", "Temp", "Wind"),
        rownames = FALSE,
        options = list(pageLength = 8, dom = "tip")
      )
    })
  })
}
