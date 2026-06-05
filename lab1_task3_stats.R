# Data Wrangling Lab 1
# Task 3: Summary Statistics

# Employees data frame
employees <- data.frame(
  Name          = c("John", "Sarah", "Mike", "Lisa", "Tom", "Anna"),
  Department    = c("Sales", "Marketing", "IT", "Sales", "IT", "Marketing"),
  Years_Service = c(3, 5, 2, 8, 4, 1),
  Salary        = c(48000, 62000, 55000, 71000, 59000, 45000),
  stringsAsFactors = FALSE
)

# 8. Print statistics
cat("Mean Salary:            ", mean(employees$Salary), "\n")
cat("Median Years of Service:", median(employees$Years_Service), "\n")
cat("SD of Salary:          ", sd(employees$Salary), "\n")
cat("Min Salary:            ", min(employees$Salary), "\n")
cat("Max Salary:            ", max(employees$Salary), "\n")

# 9. Custom summary function
stats_summary <- function(vec) {
  return(c(
    Min    = min(vec),
    Max    = max(vec),
    Mean   = mean(vec),
    Median = median(vec),
    Length = length(vec)
  ))
}

# Test on Salary
stats_summary(employees$Salary)