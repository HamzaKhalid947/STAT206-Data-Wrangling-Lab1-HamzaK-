# Data Wrangling Lab 1
# Task 1: Vectors

# 1a. Numeric vector
temperatures <- c(72, 68, 75, 80, 74, 78, 71)

# 1b. Character vector
cities <- c("New York", "Los Angeles", "Chicago", "Houston", "Phoenix", "Philadelphia", "San Antonio")

# 1c. TRUE where temperature > 73, FALSE otherwise
is_warm <- temperatures > 73

# 2. Inspect temperatures
class(temperatures)   # data type: "numeric"
length(temperatures)  # number of elements: 7
str(temperatures)     # full overview: type + all values

# Print to verify
temperatures
cities
is_warm