--all recordes
select * from dbo.clean_orders
select count(*) from dbo.clean_orders

--clean the product name
UPDATE clean_orders
SET Product_Name = LTRIM(RTRIM(
    REPLACE(REPLACE(REPLACE(
        REPLACE(Product_Name, NCHAR(160), ' '),
    ' ', '<>'), '><', ''), '<>', ' ')
));

--checking the extra spaces is gone or not
SELECT COUNT(*) AS bad_rows
FROM clean_orders
WHERE Product_Name LIKE '%' + NCHAR(160) + '%'
   OR Product_Name LIKE '%  %'
   OR Product_Name LIKE ' %'
   OR Product_Name LIKE '% ';

--check totals
SELECT COUNT(*) AS total_rows, ROUND(SUM(Sales), 2) AS sales,
       SUM(Quantity) AS units, ROUND(SUM(Profit), 2) AS profit
FROM clean_orders;