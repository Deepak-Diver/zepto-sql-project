# Zepto SQL Data Analysis Project (MySQL)

## Project Overview

This project focuses on analyzing a grocery delivery dataset inspired by Zepto using **MySQL**. The goal is to practice real world SQL analytics concepts such as data cleaning, aggregation, filtering, and business driven insights.

The dataset contains information about products, categories, pricing, discounts, inventory, and stock status. Through this project, various analytical questions are answered to simulate how a data analyst would explore and validate business data.

---

## Tools & Technologies Used

* MySQL (MySQL Workbench)
* CSV dataset (imported into MySQL)
* SQL (DDL + DML + analytical queries)

---

## Database & Table Structure

### Database

```sql
CREATE DATABASE zepto_sql;
USE zepto_sql;
```

### Table: `zepto`

| Column Name            | Description                                   |
| ---------------------- | --------------------------------------------- |
| sku_id                 | Unique product identifier                     |
| category               | Product category                              |
| name                   | Product name                                  |
| mrp                    | Maximum retail price                          |
| discountPercent        | Discount percentage                           |
| discountedSellingPrice | Final selling price after discount            |
| weightInGms            | Product weight in grams                       |
| quantity               | Quantity sold                                 |
| availableQuantity      | Available stock                               |
| outOfStock             | Stock status (0 = In stock, 1 = Out of stock) |

---

## Data Cleaning & Assumptions

* Removed products with zero selling price
* Converted prices from paise to rupees where required
* Boolean values standardized to `0` and `1`
* Rows with malformed text or invalid numeric values were excluded during import
* `quantity` treated as units sold
* `availableQuantity` treated as current inventory stock
* Revenue calculations based on **quantity sold**, not available stock

---

## Key Analytical Questions Answered

### 1. Basic Data Exploration

```sql
SELECT COUNT(*) FROM zepto;
SELECT * FROM zepto LIMIT 10;
```

---

### 2. Identify NULL Values

```sql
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
```

---

### 3. Top 10 Best Value Products by Discount Percentage

```sql
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;
```

---

### 4. High MRP Products That Are Out of Stock

```sql
SELECT DISTINCT name, mrp
FROM zepto
WHERE outOfStock = 1
ORDER BY mrp DESC
LIMIT 10;
```

---

### 5. Estimated Revenue Per Category

```sql
SELECT category,
       SUM(discountedSellingPrice * quantity) AS estimated_revenue
FROM zepto
GROUP BY category
ORDER BY estimated_revenue DESC;
```

---

### 6. Products with High MRP and Low Discount

```sql
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC;
```

---

### 7. Top 5 Categories by Average Discount Percentage

```sql
SELECT category,
       ROUND(AVG(discountPercent), 2) AS average_discount
FROM zepto
GROUP BY category
ORDER BY average_discount DESC
LIMIT 5;
```

---

### 8. Best Value Products by Price Per Gram (Above 100g)

```sql
SELECT DISTINCT name,
       weightInGms,
       discountedSellingPrice / weightInGms AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram ASC;
```

---

### 9. Product Weight Classification

```sql
SELECT name,
       weightInGms,
       CASE
           WHEN weightInGms < 1000 THEN 'Low'
           WHEN weightInGms < 5000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto;
```

---

### 10. Total Inventory Weight Per Category

```sql
SELECT category,
       ROUND(SUM((weightInGms * quantity) / 1000), 2) AS weight_in_kg
FROM zepto
GROUP BY category
ORDER BY weight_in_kg DESC;
```

---

## Key Learnings

* Importance of correct aggregation logic in revenue calculations
* Difference between inventory data and sales data
* Handling NULL values and malformed CSV imports
* Avoiding misuse of DISTINCT in analytical queries
* Understanding business meaning behind columns before analysis

---

## Notes

This dataset appears to be synthetically structured, with similar distribution patterns across some categories. This behavior was identified through exploratory analysis and documented as part of the learning process.

---

## Future Improvements

* Add indexing for performance optimization
* Normalize category and product tables
* Perform time based analysis if date fields are added
* Visualize insights using Power BI or Tableau

---

## Author

Deepak Kumar

Data Analyst | SQL | MySQL | Power BI | Python
