# Project 11: Simple Linear Regression & Interpretation
#
# Your Task: Complete the code below to perform the Exploratory Data Analysis (EDA),
# fit a Simple Linear Regression model (SLR), and analyze the coefficients and residuals
# for the teaching score vs. age relationship, as required by the Week 11 Summative Lab.
#
# Main Tools: tidyverse, lm(), broom (for residuals).
# Data: evals_ch5 (from the moderndive package) and gapminder (for residual analysis).
#
# ----------------------------------------------------------------------

# 0. SETUP: Load necessary libraries
# TODO: Install 'moderndive' and 'gapminder' if you haven't already.

library(tidyverse)
library(moderndive) # Contains the evals_ch5 dataset
library(broom)     # Used for generating residuals and fitted values
library(gapminder) # Contains the Hans Rosling/gapminder data

# ----------------------------------------------------------------------
# 1. EXPLORATORY DATA ANALYSIS (EDA) - evals_ch5
# Task: Analyze the relationship between teaching score (Y) and age (X). (Q1)
# ----------------------------------------------------------------------

# A. Display raw data values (First 10 rows)
# TODO: Display the first 10 rows of the evals_ch5 data frame.


# B. Compute summary statistics
# TODO: Compute the mean, median, and standard deviation for 'score' and 'age'.


# C. Create data visualizations
# TODO: Create a scatter plot of score (Y) vs. age (X).
# HINT: Add the regression line using geom_smooth(method = "lm").
score_age_plot <- evals_ch5 |>
  ggplot(aes(x = age, y = score)) +
  geom_point(alpha = 0.5) +
  labs(
    title = "Teaching Score vs. Age",
    x = "Professor Age",
    y = "Teaching Score (out of 5)"
  ) +
  # TODO: Add the line of best fit here.
  
  print(score_age_plot)


# ----------------------------------------------------------------------
# 2. SIMPLE LINEAR REGRESSION (SLR) MODEL - evals_ch5
# Task: Fit the model lm(score ~ age, data = evals_ch5). (Q2)
# ----------------------------------------------------------------------

# TODO: Fit the Simple Linear Regression model and save it as score_model.
score_model <- lm(score ~ age, data = evals_ch5)


# Display the model summary (required for interpretation)
# Note: For the full lab, use get_regression_table() if possible, or summary() otherwise.
# TODO: Display the model summary here.


# ----------------------------------------------------------------------
# 3. RESIDUAL ANALYSIS - evals_ch5
# Task: Generate a data frame of the model's residuals and fitted values. (Q3)
# ----------------------------------------------------------------------

# We use the broom::augment() function to add the fitted values (.fitted)
# and the residuals (.resid) back to the original data frame.
# TODO: Apply the augment() function to score_model and save the result as model_output.
model_output <- augment(score_model)

# Display the first 10 rows of the augmented data frame
# TODO: Display the first 10 rows of model_output.


# ----------------------------------------------------------------------
# 4. HANS ROSLING DATA EXPLORATION (Gapminder)
# Task: EDA and Visualization of Life Exp. by Continent. (Q4)
# ----------------------------------------------------------------------

# A. Summary Statistics
# TODO: Compute the mean and median life expectancy for each continent.
lifeExp_summary <- gapminder |>
  group_by(continent) |>
  # TODO: Compute mean_lifeExp and median_lifeExp here.
  ungroup()

# B. Visualization
# TODO: Create a visualization (e.g., boxplot or bar plot) that shows the differences
# in life expectancy across continents. Explain the difference in the .Rmd file.


# ----------------------------------------------------------------------
# 5. GDP EXPLORATION
# Task: EDA of gdpPercap by Continent. (Q5)
# ----------------------------------------------------------------------

# A. Summary Statistics
# TODO: Compute the mean and median gdpPercap for each continent.
gdp_summary <- gapminder |>
  group_by(continent) |>
  # TODO: Compute mean_gdp and median_gdp here.
  ungroup()

# B. Visualization
# TODO: Create a visualization (e.g., boxplot) that shows the differences in
# GDP per capita across continents. Explain the difference in the .Rmd file.


# ----------------------------------------------------------------------
# 6. RESIDUAL INTERPRETATION (Outlier Identification)
# Task: Identify the most positive and most negative residuals (Q6 & Q7)
# NOTE: This requires fitting a model NOT included in the original lab. We use
#       the model lm(lifeExp ~ continent, data = gapminder) to generate residuals.
# ----------------------------------------------------------------------

# A. Fit the model and augment the data to get residuals
lifeExp_continent_model <- lm(lifeExp ~ continent, data = gapminder)
lifeExp_output <- augment(lifeExp_continent_model)


# B. Identify 5 countries with the 5 smallest (most negative) residuals (Q6)
# These countries have a life expectancy much lower than their continent's average.
# TODO: Arrange lifeExp_output by .resid and display the top 5 (head)
smallest_residuals <- lifeExp_output |>
  # TODO: Insert arrange() and head() here.
  
  print("--- 5 Smallest (Most Negative) Residuals (Life Exp < Continent Avg) ---")
print(smallest_residuals)


# C. Identify 5 countries with the 5 largest (most positive) residuals (Q7)
# These countries have a life expectancy much higher than their continent's average.
# TODO: Arrange lifeExp_output by .resid and display the bottom 5 (tail)
largest_residuals <- lifeExp_output |>
  # TODO: Insert arrange(desc()) and head() here.
  
  print("--- 5 Largest (Most Positive) Residuals (Life Exp > Continent Avg) ---")
print(largest_residuals)


# ----------------------------------------------------------------------
# PROJECT COMPLETION CHECK
# ----------------------------------------------------------------------

# If the code runs top-to-bottom without error and all outputs are visible,
# the coding portion of the project is complete. Proceed to the written analysis.
