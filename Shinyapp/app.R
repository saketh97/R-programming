#install.packages(c("shiny", "httr", "jsonlite", "rsconnect"))

library(shiny)
library(httr)
library(jsonlite)

ui <- fluidPage(
  titlePanel("API Demo"),
  actionButton("go", "Fetch Hyderabad weather"),
  verbatimTextOutput("result")
)

server <- function(input, output, session) {
  data <- eventReactive(input$go, {
    resp <- GET(
      "https://api.open-meteo.com/v1/forecast",
      query = list(latitude = 17.38, longitude = 78.48, current_weather = "true"),
      timeout(10)
    )
    stop_for_status(resp)
    fromJSON(content(resp, as = "text", encoding = "UTF-8"))$current_weather
  })
  output$result <- renderPrint(data())
}

shinyApp(ui, server)