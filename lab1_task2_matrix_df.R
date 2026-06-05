# Data Wrangling Lab 1
# Task 2: Matrix and Data Frame

# 3. Create 3x4 sales matrix
sales_matrix <- matrix(
  c(120, 135, 140, 150,
    110, 125, 130, 145,
    115, 130, 135, 155),
  nrow = 3, ncol = 4, byrow = TRUE
)
rownames(sales_matrix) <- c("Store_A", "Store_B", "Store_C")
colnames(sales_matrix) <- c("Q1", "Q2", "Q3", "Q4")
sales_matrix

# 4a. Total sales per store
rowSums(sales_matrix)

# 4b. Total sales per quarter
colSums(sales_matrix)

# 4c. Overall average
mean(sales_matrix)

# 5. Create employees data frame
employees <- data.frame(
  Name          = c("John", "Sarah", "Mike", "Lisa", "Tom", "Anna"),
  Department    = c("Sales", "Marketing", "IT", "Sales", "IT", "Marketing"),
  Years_Service = c(3, 5, 2, 8, 4, 1),
  Salary        = c(48000, 62000, 55000, 71000, 59000, 45000),
  stringsAsFactors = FALSE
)
employees

# 6a. Row for Lisa
employees[employees$Name == "Lisa", ]  # logical indexing
employees[4, ]                          # positional indexing

# 6b. Salary column
employees$Salary          # $ operator
employees[["Salary"]]     # [[ ]] operator

# 6c. Sales department employees
employees[employees$Department == "Sales", ]  # logical indexing
subset(employees, Department == "Sales")      # subset()

# 6d. Years_Service > 3
employees[employees$Years_Service > 3, ]  # logical indexing
subset(employees, Years_Service > 3)      # subset()

# 7. Add Bonus column (5% of Salary)
employees$Bonus <- employees$Salary * 0.05
employees