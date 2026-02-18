CREATE DATABASE chocolate_sales_db;
USE chocolate_sales_db;

SELECT COUNT(*) FROM choco;
DROP TABLE chocolate_sales;


#Check NULL Values.

SELECT * FROM choco
WHERE Date IS NULL
	OR Product IS NULL
    OR Amount IS NULL;


#Check duplicate records.

SELECT Date,Product,Country,COUNT(*) AS cnt
FROM choco
GROUP BY Date,Product,Country
HAVING cnt > 1;


#Total Sales,Quantity and Profit.

SELECT SUM(Total_Amount) AS total_sales
FROM choco;

#Top Selling Products.
SELECT Product,SUM('Amount(in $)') AS total
FROM choco
GROUP BY Product
ORDER BY total DESC;

#Monthly Sales Trend
SELECT MONTH(date) AS month,
SUM(sales) AS monthly_sales
FROM chocolate_sales
GROUP BY month
ORDER BY month;

#Year-wise Sales
SELECT YEAR(date) AS year,SUM(sales) AS yearly_sales
FROM chocolate_sales
GROUP BY year;

#Sales by Region
SELECT region,SUM(sales) AS total_sales
FROM  chocolate_sales
GROUP BY region
ORDER BY total_sales DESC;

#Profit by Product
SELECT product,SUM(profit) AS total_profit
FROM chocolate_sales
GROUP BY product
ORDER BY total_profit DESC;

#Top 5 products by Sales
SELECT product,SUM(sales) AS total_sales
FROM  chocolate_sales
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;

#Running Total of Sales
SELECT product,SUM(sales) AS total_sales,
RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM chocolate_sales
GROUP BY product;