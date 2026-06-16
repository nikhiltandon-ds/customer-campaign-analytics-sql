# Customer Campaign Analytics 📊

This repository contains a complete data analytics project focusing on customer marketing campaign conversions. 

## Project Overview

A bank wants to analyze the effectiveness of its recent marketing campaigns. The goal of this analysis is to identify patterns in customer demographics and previous interactions that lead to a successful subscription (conversion).

## Repository Contents

* **`customers.csv`**: Contains demographic information about the bank's customers (e.g., age, job, marital status, education, balance, city).
* **`campaigns.csv`**: Contains details about the marketing campaigns targeting those customers (e.g., contact type, number of contacts, previous campaign outcome, conversion status).
* **`Customer_Campaign_Analytics.sql`**: A comprehensive SQL script that sets up the database schema, imports the data (conceptually), and runs analytical queries to extract business insights.

## SQL Analysis Highlights

The SQL script performs the following analyses:
1.  **Database Creation**: Sets up the tables with appropriate data types and foreign key relationships.
2.  **Conversion Rates by Job**: Identifies which professions have the highest likelihood of converting.
3.  **Impact of Previous Outcomes**: Analyzes how a customer's history with previous campaigns affects their current conversion rate.
4.  **Optimal Contact Methods**: Evaluates the success rates of different contact channels (e.g., phone vs. email).

## Setup Instructions

To run this project locally:
1.  Ensure you have a SQL database environment setup (e.g., MySQL, PostgreSQL).
2.  Run the `Customer_Campaign_Analytics.sql` script to create the tables.
3.  Import the data from the CSV files into your database using your preferred method (e.g., `LOAD DATA INFILE` or a database management tool).
4.  Execute the analytical queries provided in the script.
