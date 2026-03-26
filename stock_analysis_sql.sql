CREATE DATABASE StockMarketAnalysis;
USE StockMarketAnalysis;
USE StockMarketAnalysis;

CREATE TABLE StockData (
    Ticker      NVARCHAR(50),
    [Date]      DATE,
    [Open]      FLOAT,
    High        FLOAT,
    Low         FLOAT,
    [Close]     FLOAT,
    Adj_Close   FLOAT,
    Volume      BIGINT
);
SELECT name FROM sys.tables;
DROP TABLE StockData;
EXEC sp_rename 'combined_stocks_', 'StockData';
select top 10 * from StockData;
SELECT TOP 10 * FROM symbols_valid_meta;
SELECT COUNT(*) AS TotalRows FROM StockData;
SELECT COUNT(*) AS TotalRows FROM symbols_valid_meta;


---Query 1 — Top Performing Stocks by Average Closing Price:
SELECT Ticker,ROUND(AVG([Close]), 2) AS Avg_Closing_Price FROM StockData
GROUP BY Ticker ORDER BY Avg_Closing_Price DESC;

----Query 2 — Monthly Volume Trends:
select Ticker, Round(Avg(Volume),0) as avg_monthly_volume,Year([Date]) as Year , Month([Date]) as Month from StockData
group by ticker,year([Date]),month([Date])
order by ticker,year([Date]),month([Date]);

----Query 3 — Day Over Day Price Change:
SELECT Ticker,[Date],[Close],LAG([Close]) OVER (PARTITION BY Ticker ORDER BY [Date]) AS Previous_Day_Close,
ROUND([Close] - LAG([Close]) OVER (PARTITION BY Ticker ORDER BY [Date]), 2) 
 AS Daily_Change FROM StockData ORDER BY Ticker, [Date];

----Query 4 — Top 5 Best Performing Stocks by Ranking:
SELECT Ticker,ROUND(AVG([Close]), 2) AS Avg_Close,RANK() OVER (ORDER BY AVG([Close]) DESC) 
AS Rank FROM StockData GROUP BY Ticker ORDER BY Rank;

----Query 5 — 7 Day Moving Average:
SELECT  Ticker, [Date],[Close], ROUND(AVG([Close]) OVER (PARTITION BY Ticker ORDER BY [Date] 
 ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS Moving_Avg_7Day
FROM StockData ORDER BY Ticker, [Date];

----Query 6 — Highest Volatility Stocks:
SELECT Ticker, ROUND(MAX([High]) - MIN([Low]), 2) AS Price_Range,ROUND(STDEV([Close]), 2) AS Price_Volatility
FROM StockData GROUP BY Ticker ORDER BY Price_Volatility DESC;

----Query 7 — Company Wise Analysis using JOIN:
SELECT s.Ticker,  m.Security_Name, m.Listing_Exchange,
    ROUND(AVG(s.[Close]), 2) AS Avg_Close,
    ROUND(MAX(s.[High]), 2) AS All_Time_High,
    ROUND(MIN(s.[Low]), 2) AS All_Time_Low,
    ROUND(AVG(s.Volume), 0) AS Avg_Volume
FROM StockData s JOIN symbols_valid_meta m ON s.Ticker = m.Symbol
GROUP BY s.Ticker, m.Security_Name, m.Listing_Exchange ORDER BY Avg_Close DESC;


