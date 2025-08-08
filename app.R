## app.R ##
library(shiny)
library(ggplot2)

# Define UI
ui <- fluidPage(
  withMathJax(),
  titlePanel("Function Grapher"),
  sidebarLayout(
    sidebarPanel(
      textInput("func", "Enter a function of x:", value = "sin(x)"),
      sliderInput("x_range", "Range of x:",
                  min = -20, max = 20, value = c(-10, 10))
    ),
    mainPanel(
      plotOutput("plot"),
      uiOutput("func_display")
    )
  )
)

# Define server logic
server <- function(input, output) {

  output$plot <- renderPlot({
    # generate x values
    x_vals <- seq(input$x_range[1], input$x_range[2], length.out = 200)

    # create a dataframe
    data <- data.frame(x = x_vals)

    # try to evaluate the function, with error handling
    data$y <- try(with(data, eval(parse(text = input$func))), silent = TRUE)

    # if the function is valid, plot it
    if (!inherits(data$y, "try-error")) {
      ggplot(data, aes(x = x, y = y)) +
        geom_line() +
        labs(title = paste("Graph of y =", input$func),
             x = "x",
             y = "y")
    } else {
      # if the function is invalid, show an error message on the plot
      ggplot() +
        annotate("text", x = 0, y = 0, label = "Invalid function", size = 6, color = "red") +
        theme_void()
    }
  })

  output$func_display <- renderUI({
    withMathJax(paste0("$$y = ", input$func, "$$"))
  })

}

# Run the application
shinyApp(ui = ui, server = server)
