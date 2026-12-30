-- SalesForecast database, table clean_orders
use SalesForecast
go

-- Q1. Overall KPIs
SELECT ROUND(SUM(Sales),2) AS total_sales, SUM(Quantity) AS units,
       COUNT(DISTINCT Order_ID) AS orders, ROUND(SUM(Profit),2) AS profit
FROM clean_orders;

-- Q2. Yearly sales and growth
SELECT [Year], ROUND(SUM(Sales),2) AS sales,
       ROUND((SUM(Sales) / LAG(SUM(Sales)) OVER (ORDER BY [Year]) - 1) * 100, 1) AS growth_pct
FROM clean_orders GROUP BY [Year] ORDER BY [Year];

-- Q3. Monthly trend with 3-month moving average
WITH m AS (
  SELECT [Year], [Month], SUM(Sales) AS sales
  FROM clean_orders GROUP BY [Year], [Month])
SELECT [Year], [Month], ROUND(sales,2) AS sales,
       ROUND(AVG(sales) OVER (ORDER BY [Year], [Month] ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_avg_3m
FROM m ORDER BY [Year], [Month];

-- Q4. Weekly trend (weeks start on Monday)
SELECT DATEADD(DAY, -(DATEDIFF(DAY,'19000101',Order_Date) % 7), Order_Date) AS week_start,
       ROUND(SUM(Sales),2) AS sales
FROM clean_orders
GROUP BY DATEADD(DAY, -(DATEDIFF(DAY,'19000101',Order_Date) % 7), Order_Date)
ORDER BY week_start;

-- Q5. Daily trend
SELECT Order_Date, ROUND(SUM(Sales),2) AS sales
FROM clean_orders GROUP BY Order_Date ORDER BY Order_Date;

-- Q6. Peak months (seasonality)
SELECT [Month], ROUND(SUM(Sales)/4,2) AS avg_sales
FROM clean_orders GROUP BY [Month] ORDER BY avg_sales DESC;

-- Q7. Category and sub-category performance
SELECT Category, Sub_Category, ROUND(SUM(Sales),2) AS sales,
       SUM(Quantity) AS units, ROUND(SUM(Profit),2) AS profit
FROM clean_orders GROUP BY Category, Sub_Category ORDER BY sales DESC;

-- Q8. Forecast test: predict 2014 as 2013 x (2013 growth), compare with actual
WITH y AS (
  SELECT [Month],
         SUM(CASE WHEN [Year]=2012 THEN Sales END) AS s2012,
         SUM(CASE WHEN [Year]=2013 THEN Sales END) AS s2013,
         SUM(CASE WHEN [Year]=2014 THEN Sales END) AS s2014
  FROM clean_orders GROUP BY [Month]),
f AS (
  SELECT [Month], s2014 AS actual,
         s2013 * SUM(s2013) OVER () / SUM(s2012) OVER () AS forecast
  FROM y)
SELECT [Month], ROUND(actual,2) AS actual_2014, ROUND(forecast,2) AS forecast_2014,
       ROUND(ABS(actual-forecast)/actual*100,1) AS error_pct
FROM f ORDER BY [Month];

-- Q9. Forecast for 2015
WITH y AS (
  SELECT [Month],
         SUM(CASE WHEN [Year]=2013 THEN Sales END) AS s2013,
         SUM(CASE WHEN [Year]=2014 THEN Sales END) AS s2014
  FROM clean_orders GROUP BY [Month])
SELECT [Month], ROUND(s2014 * SUM(s2014) OVER () / SUM(s2013) OVER (),2) AS forecast_2015
FROM y ORDER BY [Month];

-- Q10. Sub-categories likely to be in high demand in 2015 (units)
WITH s AS (
  SELECT Sub_Category,
         SUM(CASE WHEN [Year]=2013 THEN Quantity ELSE 0 END) AS u2013,
         SUM(CASE WHEN [Year]=2014 THEN Quantity ELSE 0 END) AS u2014
  FROM clean_orders GROUP BY Sub_Category)
SELECT Sub_Category, u2013, u2014,
       ROUND(u2014 * 1.0 * u2014 / NULLIF(u2013,0), 0) AS expected_units_2015
FROM s ORDER BY expected_units_2015 DESC;
