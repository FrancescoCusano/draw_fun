# Function Grapher Shiny App

This is a simple Shiny app that graphs a function of x using ggplot2 and displays the function using MathJax.

## How to run the app

1. Make sure you have R and Shiny installed.
2. You will also need the `ggplot2` package. You can install it by running the following command in R:
   ```R
   install.packages("ggplot2")
   ```
3. Run the app by executing the following command in your R console from the root directory of this project:
   ```R
   shiny::runApp('app.R')
   ```

The app will open in a new window or in your web browser. You can then enter a function of x in the text box, select a range for x using the slider, and the app will display the graph of the function.
