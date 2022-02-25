#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    http://shiny.rstudio.com/
#

library(shiny)
icu <- readRDS("~/biostat-203b-2022-winter/hw3/mimiciv_shiny/mimic_icu_cohort.rds")
head(icu)
#icu_cohort <- readRDS("~/203b-hw/hw3/mimic_icu_cohort.rds")

# Define UI for application that draws a histogram
ui <- fluidPage(
    titlePanel("ICU Cohort Data"),
    
    sidebarLayout(
  
        sidebarPanel(
            selectInput("variable","Vitals & Lab Measurements & Age Admission:",
            choices = c("Mean Blood Pressure"="mean_blood_pressure", 
                        "Systolic Blood Pressure" = "systolic_blood_pressure",
            "Body Temperature" = "temperature", "Heart Rate" = "heart_rate", 
            "Respiratory Rate" = "respiratory_rate", "Bicarbonate"="bicarbonate",
            "Calcium"="calcium","Chloride"="chloride", "Creatinine"="creatinine",
                                   "Potassium"="potassium","Sodium"="sodium",
            "Hematocrit"="hematocrit", "Glucose"="glucose",
            "White Blood Cell Count"="white_blood_cell_count",
                                   "Age At Admission"="age_at_admission")),
            selectInput("demo", "Gender & Ethnicity:",
                        choices = c("Gender"="gender","Ethnicity"="ethnicity")),
            hr(),
    helpText("I decided to keep numerical data and categorical data seperate, 
             therefore we have two selectInput here")
    ),
        mainPanel(
            h2("Summary Statistics"),
            verbatimTextOutput("sum"),
            plotOutput("hist"),
            plotOutput("bar"),
            verbatimTextOutput("table")
        )
  )
)
      
          

# Define server logic required to draw a histogram
server <- function(input, output) {
  icu <- readRDS("~/biostat-203b-2022-winter/hw3/mimiciv_shiny/mimic_icu_cohort.rds")
  output$sum <- renderPrint({
        summary(icu[input$variable])
    })
    output$table <- renderPrint({
        table(icu[input$demo])
    })
    output$hist <- renderPlot({
        x <- icu[,input$variable]
        hist(x,col="orange",xlab=input$variable)
})
    output$bar <- renderPlot({
        barplot(table(icu[input$demo]),main=input$demo,col="blue")
    })
    

}
# Run the application 
shinyApp(ui = ui, server = server)
