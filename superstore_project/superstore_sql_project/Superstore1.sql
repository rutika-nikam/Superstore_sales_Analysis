USE Superstore_DB;

SELECT COUNT(*) 
FROM sales_data;

SELECT *
FROM sales_data
LIMIT 10;

SELECT *
FROM sales_data
WHERE Sales IS NULL;

SELECT *
FROM sales_data
WHERE 'Order ID' IS NULL;

SELECT *
FROM sales_data
WHERE 'Customer Name' IS NULL;

SELECT *
FROM sales_data
WHERE Profit IS NULL;

SELECT *
FROM sales_data
WHERE TRIM(`Customer Name`) = '';

SELECT *
FROM sales_data
WHERE TRIM(`Order ID`) = '';

SELECT *
FROM sales_data
WHERE TRIM(`Sub-Category`) = '';

SELECT *
FROM sales_data
WHERE TRIM(Region) = '';

SELECT *
FROM sales_data
WHERE TRIM(City) = '';

SELECT *
FROM sales_data
WHERE TRIM(State) = '';

SELECT *                                                                 /*null values*/
FROM sales_data
WHERE TRIM(Segment) = '';

SELECT *
FROM sales_data                                                       /* blank value*/
WHERE Sales = '';

SELECT *
FROM sales_data
WHERE Profit IS NULL;

SELECT *,
COUNT(*) AS Duplicate_Count
FROM sales_data
GROUP BY                                                          /*duplicate*/
`Row ID`, `Order ID`, `Order Date`, `Ship Date`,
`Ship Mode`, `Customer ID`, `Customer Name`,
Segment, Country, City, State, `Postal Code`,
Region, `Product ID`, Category, `Sub-Category`,
`Product Name`, Sales, Quantity, Discount, Profit
HAVING COUNT(*) > 1;

describe sales_data;

SELECT COUNT(*) AS Total_Records
FROM sales_data;



