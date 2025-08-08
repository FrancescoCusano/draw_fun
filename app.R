library(shiny)

# Define UI
ui <- fluidPage(
  titlePanel("Function Plotter"),
  sidebarLayout(
    sidebarPanel(
      textInput("func", "Enter a function of x:", value = "x^2"),
      sliderInput("x_range", "x-axis range:",
                  min = -100, max = 100, value = c(-10, 10))
    ),
    mainPanel(
      plotOutput("plot")
    )
  )
)

# Define server logic
server <- function(input, output) {
  output$plot <- renderPlot({
    # Create a sequence of x values
    x <- seq(input$x_range[1], input$x_range[2], length.out = 1000)
    
    # Create an environment for safe evaluation
    env <- new.env()
    env$x <- x
    
    # Try to evaluate the function entered by the user
    y <- try(eval(parse(text = input$func), env), silent = TRUE)
    
    # Check if the evaluation was successful
    if (inherits(y, "try-error") || !is.numeric(y)) {
      # If not, plot nothing and show an error message
      plot(NULL, xlim = c(0, 1), ylim = c(0, 1), type = "n",
           main = "Invalid function", xlab = "", ylab = "")
      text(0.5, 0.5, "Please enter a valid function of x.", cex = 1.5)
    } else {
      # If successful, plot the function
      plot(x, y, type = "l", col = "blue", lwd = 2,
           main = paste("Graph of y =", input$func),
           xlab = "x", ylab = "y")
    }
  })
}

# Run the application
shinyApp(ui = ui, server = server)
