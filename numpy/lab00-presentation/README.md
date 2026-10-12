# Lab 00: Introduction to NumPy — Sales Data Analysis
## Goal

Practice applying NumPy to basic sales data analysis tasks based on slides 17–20 of the lecture presentation.

The lab includes the following tasks:

- **Simulating Sales Data** — Slide 17
- **Computing Monthly Averages** — Slide 18
- **Performance Comparison** — Slide 19
- **Weekly Sales Aggregation** — Slide 20

Practice creating and manipulating numerical data, calculating averages, comparing performance, and aggregating sales data using NumPy.

## Submission

- Create your branch from `main`: `numpy-lab00-surname`.
- Save your solution as `numpy/lab00-introduction/lab00_solution.ipynb`.
- Complete all four tasks from slides 17–20.
- Push your branch to your repository.
- Send the instructor your repository URL and branch name.

## Deadline

12 October 2026, 18:00 (Bishkek time, UTC+6)


## Assessment

- The notebook runs without errors.
- All four tasks are completed.
- NumPy operations are used appropriately.
- Results are explained in Markdown cells.
- The notebook is organized and readable.

<!-- ######################################### LABS #########################################-->

Lab: Simulating Sales Data

Let’s simulate daily sales data for multiple products over a year to practice NumPy array operations.

python
import numpy as np

# Set a seed for reproducibility
np.random.seed(42)

# Parameters
num_days = 364
num_products = 4

# Simulate daily sales units
daily_sales = np.random.randint(
    low=10,
    high=101,
    size=(num_days, num_products)
)

# Display shape and first 5 days
print("Shape:", daily_sales.shape)
print("First 5 days:\n", daily_sales[:5])
Lab: Computing Monthly Averages

Reshaping daily sales data into monthly structure to calculate average daily sales per product per month.

Flow: Daily Sales (360 × 4) → Reshaped (12 × 30 × 4) → Monthly Averages (12 × 4)

Vectorized Implementation:

python
import numpy as np

# Parameters
num_days = 360  # 12 months of 30 days
num_products = 4

# Simulate daily sales units
daily_sales = np.random.randint(low=10, high=101, size=(num_days, num_products))

# Reshape into (months, days_per_month, products)
monthly_sales = daily_sales.reshape(12, 30, 4)

# Calculate average daily sales per product per month
monthly_avg_sales = monthly_sales.mean(axis=1)
Lab: Performance Comparison

Let’s benchmark two approaches to calculate the total sales across all products and days:

Python Loop Approach:

python
def sum_with_loop(data):
    total = 0
    for row in data:
        for item in row:
            total += item
    return total

# Timing
%timeit sum_with_loop(daily_sales)

Vectorized np.sum():

python
# Using NumPy's vectorized sum
%timeit np.sum(daily_sales)

Note: Delegates iteration to optimized C code.

Performance Results: bar chart comparing the Python loop time against the vectorized time (the loop is much slower).

Key Takeaway:

Vectorized operations are 50–100x faster.
Vectorization is essential for data analysis.
Lab: Weekly Sales Aggregation

Transform daily sales data into weekly totals using NumPy reshaping and aggregation.

Flow: (364, 4) → (52, 7, 4) → (52, 4)

Code Example:

python
# daily_sales shape is (364, 4)
# 364 days = 52 weeks * 7 days

import numpy as np

# Reshape into (weeks, days_per_week, products)
weekly_sales_data = daily_sales.reshape(52, 7, 4)

# Sum across 'days' axis to get weekly totals
total_weekly_sales = weekly_sales_data.sum(axis=1)

print("Shape of total_weekly_sales:", total_weekly_sales.shape)
print("Total sales for the first week:")
print(total_weekly_sales[0])