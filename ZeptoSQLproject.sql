CREATE DATABASE zepto_sql;
USE zepto_sql;

CREATE TABLE IF NOT EXISTS zepto(
sku_id INT NOT NULL AUTO_INCREMENT,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp DECIMAL(8,2),
discountPercent DECIMAL(5,2),
availableQuantity INT,
discountedSellingPrice DECIMAL(8,2),
weightInGms INT,
outOfStock BOOLEAN,
quantity INT,
PRIMARY KEY (sku_id)
); 

-- Data Exploration
-- count of rows 
SELECT count(*) FROM ZEPTO;

-- sample data
SELECT * FROM zepto
LIMIT 10;

-- null values
SELECT *
FROM zepto
WHERE name IS NULL
OR category IS NULL
OR mrp IS NULL
OR discountPercent IS NULL
OR availableQuantity IS NULL
OR discountedSellingPrice IS NULL
OR weightInGms IS NULL
OR outOfStock IS NULL
OR quantity IS NULL;

-- Different product categories  
SELECT DISTINCT category 
FROM zepto
ORDER BY category;

-- stock or out
SELECT count(name),outOfStock
FROM zepto
group by outOfStock; 

-- Product names present multiple times
SELECT name,count(sku_id)
FROM zepto
GROUP BY name
HAVING COUNT(sku_id)>1
ORDER BY COUNT(sku_id) DESC;

-- Data cleaning
-- products where price=0
 SELECT name, discountedSellingPrice
 FROM zepto
 WHERE discountedSellingPrice=0;
 
 DELETE FROM zepto
 WHERE discountedSellingPrice=0;
 
 SET SQL_SAFE_UPDATES = 0;
 
 -- convert paise o rupees
 UPDATE zepto
 SET mrp=mrp/100,
 discountedSellingPrice=discountedSellingPrice/100;
 
-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- Q2. What are the Products with High MRP but Out of Stock
SELECT DISTINCT name,mrp,outOfStock
FROM zepto
WHERE outOfStock=1 
ORDER BY mrp DESC
LIMIT 10;

-- Q3. Calculate Estimated Revenue for each category
SELECT category,SUM(discountedSellingPrice * quantity) AS estimated_revenue
FROM ZEPTO
GROUP BY category
ORDER BY estimated_revenue DESC;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name,mrp,discountPercent
FROM ZEPTO
WHERE mrp>500 AND discountPercent<10
ORDER BY mrp DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category,ROUND(AVG(discountPercent),2) AS average_discount
FROM zepto 
GROUP BY category
ORDER BY average_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name,weightInGms,discountedSellingPrice/weightInGms as price_per_gram
FROM zepto
WHERE weightInGms>=100
ORDER BY price_per_gram ASC;

-- Q7. Group the products into categories like Low, Medium, Bulk.
SELECT name,weightInGms,
CASE WHEN weightInGms<1000 THEN 'Low'
	WHEN weightInGms<5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto;

-- Q8. What is the Total Inventory Weight Per Category
SELECT category,round(SUM((weightInGms*quantity)/1000),2) AS weight_in_kg
FROM zepto
GROUP BY category
ORDER BY weight_in_kg DESC;
 
 
 
 