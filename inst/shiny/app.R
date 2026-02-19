library(shiny)
library(kmeansPackage)  # load your package

ui <- fluidPage(
  titlePanel("k-means clustering"),

  sidebarLayout(
    sidebarPanel(
      selectInput('xcol', 'X Variable', names(iris)),
      selectInput('ycol', 'Y Variable', names(iris),
                  selected = names(iris)[[2]]),
      numericInput('clusters', 'Cluster count', 3, min = 1, max = 9)
    ),

    mainPanel(
      plotOutput('plot1'),
      tableOutput('clusterTable')
    )
  )
)

server <- function(input, output, session) {

  selectedData <- reactive({
    iris[, c(input$xcol, input$ycol)]
  })

  clusters <- reactive({
    kmeansPackage::compute_clusters(selectedData(), centers = input$clusters)
  })

  output$plot1 <- renderPlot({
    kmeansPackage::plot_clusters(selectedData(), clusters())
  })

  output$clusterTable <- renderTable({
    head(clusters()$cluster, 10)  # show only first 10 rows
  })
}

options(shiny.launch.browser = TRUE)
shinyApp(ui = ui, server = server)
