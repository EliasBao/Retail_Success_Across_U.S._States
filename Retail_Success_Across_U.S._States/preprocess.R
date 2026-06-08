library(tidyverse)
library(readxl)

# =====================================================
# Read Data
# =====================================================

superstore <- read_excel("superstore.xlsx")

population <- read_csv(
  "us-states---ranking-by-population-2026.csv"
)

gdp <- read_csv(
  "gdp-by-state-2026.csv"
)

income <- read_csv(
  "median-household-income-by-state-2026.csv"
)

# =====================================================
# Keep USA only
# =====================================================

superstore_us <- superstore %>%
  filter(Country == "United States")

# Remove DC because external datasets do not contain it

superstore_us <- superstore_us %>%
  filter(State != "District of Columbia")

# =====================================================
# Aggregate Superstore to State Level
# =====================================================

superstore_state <- superstore_us %>%
  group_by(State) %>%
  summarise(
    Sales = sum(Sales, na.rm = TRUE),
    Profit = sum(Profit, na.rm = TRUE),
    Orders = n(),
    Quantity = sum(Quantity, na.rm = TRUE),
    .groups = "drop"
  )

# =====================================================
# Clean Population Dataset
# =====================================================

population_clean <- population %>%
  select(
    State = state,
    Population = pop2026
  )

# =====================================================
# Clean GDP Dataset
# =====================================================

gdp_clean <- gdp %>%
  select(
    State = state,
    GDP = GDPbyState_2024,
    GDP_Per_Capita = GDPPerCapita_2024
  )

# =====================================================
# Clean Income Dataset
# =====================================================

income_clean <- income %>%
  select(
    State = state,
    Income = MedianHouseholdIncomeInFourPersonHousehold_2023
  )

# =====================================================
# Merge All Datasets
# =====================================================

cleaned_dataset <- superstore_state %>%
  left_join(population_clean, by = "State") %>%
  left_join(gdp_clean, by = "State") %>%
  left_join(income_clean, by = "State")

# =====================================================
# Create Additional Metrics
# =====================================================

cleaned_dataset <- cleaned_dataset %>%
  mutate(
    Sales_Per_Capita = Sales / Population,
    Profit_Margin = Profit / Sales
  )

# =====================================================
# Check Missing Values
# =====================================================

print(
  cleaned_dataset %>%
    summarise(across(everything(), ~sum(is.na(.))))
)

# =====================================================
# Export Clean Dataset
# =====================================================

write_csv(
  cleaned_dataset,
  "cleaned_dataset.csv"
)

# =====================================================
# Preview
# =====================================================

glimpse(cleaned_dataset)

summary(cleaned_dataset)