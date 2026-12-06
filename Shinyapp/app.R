#install.packages(c("shiny", "httr", "jsonlite", "rsconnect"))

library(shiny)       # [shiny]    web app framework
library(httr)        # [httr]     HTTP client (calls the API)
library(jsonlite)    # [jsonlite] JSON parser (turns the response into R data)

# ---------- UI: what the user sees ----------
ui <- fluidPage(                                      # [shiny]
  titlePanel("API Demo"),                             # [shiny]
  actionButton("go", "Fetch Hyderabad weather"),      # [shiny]
  verbatimTextOutput("result")                        # [shiny]
)

# ---------- Server: what happens on each click ----------
server <- function(input, output, session) {          # [shiny]
  data <- eventReactive(input$go, {                   # [shiny] runs only when the button is clicked

    resp <- GET(                                      # [httr] sends the HTTP GET request
      "https://api.open-meteo.com/v1/forecast",       # [httr] API address
      query = list(latitude = 17.38,                  # [httr] becomes ?latitude=17.38&...
                   longitude = 78.48,
                   current_weather = "true"),
      timeout(10)                                     # [httr] give up after 10 seconds
    )
    stop_for_status(resp)                             # [httr] raises an error on 4xx/5xx

    fromJSON(                                         # [jsonlite] JSON text -> R list
      content(resp, as = "text", encoding = "UTF-8")  # [httr] extracts the body as text
    )$current_weather                                 # base R: pick one element of the list
  })

  output$result <- renderPrint(data())                # [shiny] shows the result in the page
}

shinyApp(ui, server)                                  # [shiny] starts the app
