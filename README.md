# Stock Market Performance Analysis using SQL

## Project Overview
Analyzed stock market data of top 5 companies (AAPL, AMZN, GOOGL, MSFT, TSLA) 
using SQL Server to identify performance trends, volatility, and trading patterns.

## Tools Used
- SQL Server
- SSMS (SQL Server Management Studio)
- Excel (Data Preparation)
- GitHub (Version Control)

##  Dataset
- Source: Kaggle — Yahoo Finance Stock Market Dataset
- Stocks: AAPL, AMZN, GOOGL, MSFT, TSLA

##  Analysis Performed
1. Top Performing Stocks by Average Closing Price
2. Monthly Volume Trends
3. Day Over Day Price Change (LAG function)
4. Top 5 Stocks by Ranking (RANK function)
5. 7 Day Moving Average (Window functions)
6. Highest Volatility Stocks (STDEV)
7. Company Wise Analysis (JOIN)

## Project Structure
```
stock-market-sql-analysis/
│
├── stock_analysis.sql    ← All 7 queries
├── screenshots/          ← Query results
└── README.md
```
## Key Findings
- AMZN had the highest average closing price
- TSLA showed highest price volatility
- AAPL had highest average trading volume
