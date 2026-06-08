library(shiny)
library(readr)
library(dplyr)
library(ggplot2)
library(maps)
library(plotly)
library(tidyr)
library(scales)

us_map <- map_data("state")

cleaned_dataset <- read_csv("cleaned_dataset.csv")

ui <- fluidPage(
  # =====================================
  # Settings
  # =====================================
  tags$head(
    
    tags$link(
      rel = "stylesheet",
      href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
    ),
    
    tags$style(HTML("
  
  .kpi-card{
      background:#0B1F3A;
      color:white;
      padding:20px;
      border-radius:12px;
      min-height:120px;
      transition:0.3s;
  }

  .kpi-card:hover{
      transform:translateY(-5px);
      box-shadow:0 10px 25px rgba(0,0,0,0.25);
  }

  .kpi-card h4{
      color:#81D8D0;
      font-weight:600;
  }

  .kpi-card h2{
      font-weight:700;
  }
  
  .chart-card{
    background:white;
    padding:20px;
    border-radius:12px;
    margin-bottom:20px;
    transition:0.3s;
  }
  
  .chart-card:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
  }
  
  body{
    background:#F5F7FA;
  }
  
  .chart-card{
    background:white;
    border-radius:12px;
    padding:20px;
  }
  "))
  ),
  
  # =====================================
  # Title
  # =====================================
  
  br(),
  
  h1(
    "Retail Success Across U.S. States",
    align="center",
    style="
    color:#002FA7;
    font-size:42px;
    font-weight:800;
    "
  ),
  
  p(
    "Understanding how population, economic strength, and purchasing power shape retail performance.",
    align = "center"
  ),
  
  hr(),
  
  # =====================================
  # Problem Statement
  # =====================================
  
  h3("Problem Statement"),
  p(
    "What socioeconomic factors influence Superstore sales performance and profitability across U.S. states?"
  ),
  hr(),
  
  # =====================================
  # Filters
  # =====================================
  
  fluidRow(
    
    column(
      4,
      selectInput(
        "state",
        "State",
        choices = c(
          "All",
          sort(unique(cleaned_dataset$State))
        )
      )
    ),
    
    column(
      4,
      selectInput(
        "metric",
        "Map Metric",
        choices = c(
          "Sales",
          "Profit",
          "Profit_Margin"
        )
      )
    ),
    
    column(
      4,
      sliderInput(
        "topn",
        "Top N States",
        min = 5,
        max = 20,
        value = 10
      )
    )
  ),
  
  hr(),
  
  # =====================================
  # KPI Row
  # =====================================
  
  fluidRow(
    
    column(
      4,
      div(
        class = "kpi-card",
        
        h4(
          icon("chart-line"),
          " Total Sales"
        ),
        
        h2(textOutput("sales_kpi"))
      )
    ),
    
    column(
      4,
      div(
        class = "kpi-card",
        
        h4(
          icon("dollar-sign"),
          " Total Profit"
        ),
        
        h2(textOutput("profit_kpi"))
      )
    ),
    
    column(
      4,
      div(
        class = "kpi-card",
        
        h4(
          icon("percent"),
          " Average Profit Margin"
        ),
        
        h2(textOutput("margin_kpi"))
      )
    )
  ),
  hr(),
  
  # =====================================
  # Chart 1
  # =====================================
  tags$h1(
    HTML(
      "SECTION 1 <span style='font-size:26px;font-weight:400;color:#444444;'>| Where Are the Sales?</span>"
    ),
    style = "
    color:#002FA7;
    font-weight:800;
    letter-spacing:2px;
    margin-bottom:20px;
  "
  ),
  
  div(
    class = "chart-card",
    h2("Sales Landscape Across U.S. States"),
    plotlyOutput(
      "chart1",
      height = "500px"
    ),
    p(
      strong("Key Insight: "),
      "Retail success is not determined by market size alone. States with strong economic conditions tend to generate higher sales, while profitability depends on how effectively revenue is converted into profit."
    )
  ),
  
  hr(),
  
  # =====================================
  # Chart 2 + Chart 3
  # =====================================
  tags$h1(
    HTML(
      " SECTION 2 <span style='font-size:26px;font-weight:400;color:#444444;'>| Which States Perform Best?</span>"
    ),
    
    style = "
        color:#002FA7;
        font-weight:800;
        letter-spacing:2px;
        margin-bottom:20px;
      "
  ),
  fluidRow(
    
    column(
      6,
      div(
        class = "chart-card",
        h3("State Performance Matrix"),
        plotlyOutput(
          "chart2",
          height = "450px"
        ),
        p(
          strong("Key Insight: "),
          "The performance matrix reveals star markets, inefficient markets, and hidden opportunities by comparing sales volume, profitability, and population size simultaneously."
        )
      )
    ),
    
    
    column(
      6,
      div(
        class="chart-card",
        h3("Economic Advantage Heatmap"),
        plotlyOutput(
          "chart3",
          height="450px"
        ),
        p(
          strong("Key Insight: "),
          "Economic strength does not always translate into strong retail performance. Several states possess high GDP and income levels but generate relatively modest sales and profits."
        )
      )
    )
  ),
  
  hr(),
  
  # =====================================
  # Chart 4 + Chart 5
  # =====================================
  tags$h1(
    HTML(
      "SECTION 3 <span style='font-size:26px;font-weight:400;color:#444444;'>| Where Are the Hidden Opportunities?</span>"
    ),
    style = "
        color:#002FA7;
        font-weight:800;
        letter-spacing:2px;
        margin-bottom:20px;
      "
  ),
  fluidRow(
    
    column(
      6,
      div(
        class="chart-card",
        h3("Opportunity Gap Analysis"),
        plotlyOutput(
          "chart4",
          height="550px"
        ),
        p(
          strong("Key Insight: "),
          "Several economically powerful states generate fewer sales than expected relative to their GDP ranking, highlighting untapped market opportunities."
        )
      )
    ),
    
    column(
      6,
      div(
        class="chart-card",
        h3("State Profile Explorer Radar"),
        selectInput(
          "profile_state",
          "Select State",
          choices = sort(unique(cleaned_dataset$State)),
          selected = "California"
        ),
        plotlyOutput(
          "chart5",
          height="475px"
        ),
        p(
          strong("Key Insight: "),
          "High-performing states typically combine strong economic capacity, large consumer markets, and healthy profitability rather than excelling in a single dimension."
        )
      )
    )
  )
)

server <- function(input, output){
  
  # =====================================
  # Reactive Data
  # =====================================
  
  filtered_data <- reactive({
    if(input$state == "All"){
      cleaned_dataset
    } else {
      cleaned_dataset %>%
        filter(State == input$state)
    }
  })
  
  # =====================================
  # KPI Cards
  # =====================================
  
  output$sales_kpi <- renderText({
    
    paste0(
      "$",
      format(
        round(sum(filtered_data()$Sales)),
        big.mark = ","
      )
    )
  })
  
  output$profit_kpi <- renderText({
    
    paste0(
      "$",
      format(
        round(sum(filtered_data()$Profit)),
        big.mark = ","
      )
    )
  })
  
  output$margin_kpi <- renderText({
    
    paste0(
      round(
        mean(filtered_data()$Profit_Margin) * 100,
        1
      ),
      "%"
    )
  })
  
  # =====================================
  # Chart 1
  # =====================================
  
  output$chart1 <- renderPlotly({
    
    metric <- input$metric
    
    map_df <- filtered_data() %>%
      mutate(
        region = tolower(State)
      )
    
    map_data_joined <- us_map %>%
      left_join(
        map_df,
        by = "region"
      )
    
    p <- ggplot(
      map_data_joined,
      aes(
        x = long,
        y = lat,
        group = group,
        fill = .data[[metric]],
        text =
          paste(
            "State:", State,
            "<br>Sales: $", round(Sales),
            "<br>Profit: $", round(Profit),
            "<br>Profit Margin:",
            round(Profit_Margin * 100,1),
            "%"
          )
      )
    ) +
      
      geom_polygon(
        color = "white",
        linewidth = 0.3
      ) +
      
      coord_fixed(1.3) +
      
      scale_fill_gradient(
        low = "#DCEAF7",
        high = "#08306B"
      ) +
      
      theme_void() +
      
      labs(
        fill = metric
      )
    
    ggplotly(
      p,
      tooltip = "text"
    )
    
  })
  # =====================================
  # Chart 2
  # =====================================
  
  output$chart2 <- renderPlotly({
    
    chart2_data <- cleaned_dataset %>%
      arrange(desc(Sales)) %>%
      slice_head(n = input$topn)
    avg_sales <- mean(chart2_data$Sales)
    avg_profit <- mean(chart2_data$Profit)
    
    p <- ggplot(
      
      chart2_data,
      
      aes(
        x = Sales,
        y = Profit,
        size = Population,
        color = Profit_Margin,
        text = paste(
          "<b>", State, "</b>",
          "<br>Sales: $", format(Sales, big.mark = ","),
          "<br>Profit: $", format(round(Profit), big.mark = ","),
          "<br>Population: ", format(Population, big.mark = ","),
          "<br>Profit Margin: ",
          round(Profit_Margin * 100, 1),
          "%"
        )
      )
      
    ) +
      
      geom_point(
        alpha = 0.8
      ) +
      
      geom_vline(
        xintercept = avg_sales,
        linetype = "dashed",
        color = "grey40"
      ) +
      
      geom_hline(
        yintercept = avg_profit,
        linetype = "dashed",
        color = "grey40"
      ) +
      
      geom_text(
        
        data = chart2_data %>%
          slice_max(Sales, n = 10),
        
        aes(label = State),
        size = 3,
        fontface = "bold",
        color = "black",
        vjust = -1
        
      ) +
      
      scale_color_gradient2(
        
        low = "#EAF2FB",
        mid = "#6FA8DC",
        high = "#08306B",
        midpoint = mean(chart2_data$Profit_Margin)
        
      ) +
      
      scale_size_continuous(
        range = c(5,20)
      ) +
      
      labs(
        x = "Total Sales",
        y = "Total Profit",
        size = "Population",
        color = "Profit Margin"
      ) +
      
      theme_minimal(base_size = 14)
    
    ggplotly(
      
      p,
      tooltip = "text"
      
    )
    
  })
  # =====================================
  # Chart 3
  # =====================================
  output$chart3 <- renderPlotly({
    
    heatmap_data <- cleaned_dataset %>%
      
      arrange(desc(Sales)) %>%
      slice_head(n = input$topn) %>%
      
      select(
        State,
        Population,
        GDP,
        Income,
        Sales,
        Profit
      ) %>%
      
      mutate(
        Population = rescale(Population),
        GDP = rescale(GDP),
        Income = rescale(Income),
        Sales = rescale(Sales),
        Profit = rescale(Profit)
      ) %>%
      
      pivot_longer(
        -State,
        names_to = "Metric",
        values_to = "Value"
      )
    
    p <- ggplot(
      heatmap_data,
      aes(
        x = Metric,
        y = reorder(State, Value),
        fill = Value,
        text = paste(
          "State:", State,
          "<br>Metric:", Metric,
          "<br>Standardized Score:",
          round(Value, 2)
        )
      )
    ) +
      
      geom_tile(
        color = "white"
      ) +
    
      scale_fill_gradient(
        low = "#EAF2FB",
        high = "#08306B"
      ) +
      
      labs(
        x = "",
        y = "",
        fill = "Score"
      ) +
      
      theme_minimal(base_size = 14) +
      theme(
        axis.text.x = element_text(
          angle = 45,
          hjust = 1
        )
      )
    
    ggplotly(
      p,
      tooltip = "text"
    )
  })
  # =====================================
  # Chart 4
  # =====================================
  
  output$chart4 <- renderPlotly({
    
    gap_data <- cleaned_dataset %>%
      mutate(
        GDP_Rank = rank(-GDP, ties.method = "first"),
        Sales_Rank = rank(-Sales, ties.method = "first"),
        Gap = Sales_Rank - GDP_Rank,
        Hover = paste(
          "<b>", State, "</b>",
          "<br>GDP Rank: ", GDP_Rank,
          "<br>Sales Rank: ", Sales_Rank,
          "<br>Opportunity Gap: ", Gap
        )
      ) %>%
      arrange(desc(abs(Gap))) %>%
      slice_head(n = input$topn)
    
    p <- ggplot(gap_data) +
      
      geom_segment(
        aes(
          x = GDP_Rank,
          xend = Sales_Rank,
          y = reorder(State, Gap),
          yend = reorder(State, Gap)
        ),
        color = "grey70",
        linewidth = 2
      ) +
      
      geom_point(
        aes(
          x = GDP_Rank,
          y = reorder(State, Gap),
          text = Hover
        ),
        color = "#002FA7",
        size = 4
      ) +
      
      geom_point(
        aes(
          x = Sales_Rank,
          y = reorder(State, Gap),
          text = Hover
        ),
        color = "#6FA8DC",
        size = 4
      ) +
      
      labs(
        x = "Ranking Position (Lower = Better)",
        y = NULL
      ) +
      
      annotate(
        "text",
        x = max(gap_data$Sales_Rank) + 4,
        y = length(unique(gap_data$State)),
        label = "● GDP Rank",
        color = "#002FA7",
        hjust = 0
      ) +
      
      annotate(
        "text",
        x = max(gap_data$Sales_Rank) + 4,
        y = length(unique(gap_data$State)) - 1,
        label = "● Sales Rank",
        color = "#6FA8DC",
        hjust = 0
      )
      
      theme_minimal(base_size = 14) +
      
      theme(
        panel.grid.major.y = element_blank(),
        legend.position = "none"
      )
    
    ggplotly(
      p,
      tooltip = "text"
    )
    
  })
  # =====================================
  # Chart 5
  # =====================================
  
  output$chart5 <- renderPlotly({
    
    radar_data <- cleaned_dataset %>%
      select(
        State,
        Population,
        GDP,
        Income,
        Sales,
        Profit_Margin
      )
    
    radar_data <- radar_data %>%
      mutate(
        Population = (Population - min(Population)) /
          (max(Population) - min(Population)),
        GDP = (GDP - min(GDP)) /
          (max(GDP) - min(GDP)),
        Income = (Income - min(Income)) /
          (max(Income) - min(Income)),
        Sales = (Sales - min(Sales)) /
          (max(Sales) - min(Sales)),
        Profit_Margin = (Profit_Margin - min(Profit_Margin)) /
          (max(Profit_Margin) - min(Profit_Margin))
      )
    
    selected_state <- radar_data %>%
      filter(State == input$profile_state)
    
    plot_ly(
      type = "scatterpolar",
      r = c(
        selected_state$Population,
        selected_state$GDP,
        selected_state$Income,
        selected_state$Sales,
        selected_state$Profit_Margin,
        selected_state$Population
      ),
      theta = c(
        "Population",
        "GDP",
        "Income",
        "Sales",
        "Profit Margin",
        "Population"
      ),
      fill = "toself",
      fillcolor = "rgba(0,47,167,0.25)",
      line = list(
        color = "#7A858E",
        width = 2
      ),
      name = selected_state$State
    ) %>%
      layout(
        polar = list(
          radialaxis = list(
            visible = TRUE,
            range = c(0,1)
          )
        ),
        showlegend = FALSE
      )
  })
  
}

shinyApp(ui, server)