# Layoffs Data Analysis Using SQL

## Project Description

This project focuses on exploring a global layoffs dataset using SQL to identify trends, patterns, and key business insights. The dataset contains information about companies, industries, countries, funding raised, layoff percentages, and layoff dates.

The goal of this project was to perform Exploratory Data Analysis (EDA) after cleaning the data, in order to better understand which companies, industries, countries, and time periods were most affected by layoffs.

## Key Questions Answered

* Which companies had the highest number of layoffs?
* Which industries were most affected by layoffs?
* Which countries recorded the highest layoffs?
* What was the maximum number of layoffs and highest layoff percentage?
* Which companies laid off 100% of their workforce?
* How did layoffs change over time by month and year?
* What was the rolling total of layoffs over time?
* Which companies had the highest layoffs each year?

## SQL Skills Used

* SELECT statements
* Filtering with WHERE
* Aggregations using SUM, MAX, and MIN
* GROUP BY and ORDER BY
* Date analysis using YEAR() and SUBSTRING()
* Common Table Expressions, also known as CTEs
* Window functions using DENSE_RANK()
* Rolling totals using SUM() OVER()
* Ranking companies by yearly layoffs

## Project Process

The analysis began by reviewing the cleaned layoffs dataset stored in the `layoffs_staging2` table. I first explored the full dataset to understand the available columns and structure.

After that, I calculated the highest total layoffs and highest layoff percentage in the dataset. I also looked at companies that laid off 100% of their workforce and ordered them by the amount of funding they had raised.

The analysis then moved into grouping layoffs by company, industry, country, and year to identify where the biggest impacts happened. I also created a monthly layoff trend and used a rolling total to show how layoffs increased over time.

Finally, I used CTEs and the DENSE_RANK window function to identify the top 5 companies with the highest layoffs for each year.

## Key Insights

* Some companies experienced complete workforce layoffs, meaning their layoff percentage was 100%.
* Layoffs varied significantly across industries, showing that some sectors were more affected than others.
* Certain countries recorded much higher layoff numbers, showing where layoffs were most concentrated.
* Monthly layoff trends helped show how layoffs progressed over time.
* Ranking companies by year made it easier to compare which companies had the largest layoffs during specific periods.

## Why This Project Matters

This project demonstrates how SQL can be used to turn raw data into meaningful business insights. Layoff data can help analysts understand market shifts, company performance challenges, funding risks, and industry-level changes.

For recruiters, this project shows my ability to explore real-world data, ask business questions, write SQL queries, and communicate insights clearly.
