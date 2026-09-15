
# Zepto SQL Data Analysis Project

## 📌 Project Overview

This project focuses on analyzing **Zepto product and inventory data using PostgreSQL**.

The objective is to explore product-level information, clean inconsistencies in the dataset, and generate useful business insights around:

- Product pricing
- Discounts
- Inventory availability
- Product weight
- Category performance
- Estimated revenue
- Price efficiency
- Stock levels

The project demonstrates practical SQL skills including **data exploration, data cleaning, aggregation, filtering, sorting, conditional logic, and business-oriented analysis**.

---

## 🛠️ Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL

### Concepts Used

- `CREATE TABLE`
- `SELECT`
- `WHERE`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `DISTINCT`
- `COUNT()`
- `SUM()`
- `AVG()`
- `ROUND()`
- `CASE`
- `UPDATE`
- `DELETE`
- Aggregate Functions
- Data Cleaning
- Data Transformation

---

## 📊 Dataset

The dataset contains product-level information from Zepto.

### Table: `zepto`

| Column | Data Type | Description |
|---|---|---|
| `sku_id` | SERIAL PRIMARY KEY | Unique identifier for each SKU |
| `category` | VARCHAR(120) | Product category |
| `name` | VARCHAR(150) | Product name |
| `mrp` | NUMERIC(8,1) | Maximum Retail Price |
| `discountPercent` | NUMERIC(5,2) | Discount percentage |
| `availableQuantity` | INTEGER | Available inventory quantity |
| `discountedSellingPrice` | NUMERIC(8,2) | Selling price after discount |
| `weightInGms` | INTEGER | Product weight in grams |
| `outOfStock` | BOOLEAN | Indicates whether the product is out of stock |
| `quantity` | INTEGER | Product quantity |

---

# 🔍 Analysis Performed

## 1. Data Exploration

The first step is to understand the size and structure of the dataset.

### Total Number of Records

```sql
SELECT COUNT(*)
FROM zepto;
````

### Preview the Dataset

```sql
SELECT *
FROM zepto
LIMIT 10;
```

### Check for Missing Values

The dataset is checked for NULL values across important columns.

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

### Explore Product Categories

```sql
SELECT DISTINCT category
FROM zepto
ORDER BY category;
```

### Analyze Stock Availability

```sql
SELECT 
    outOfStock,
    COUNT(sku_id) AS product_count
FROM zepto
GROUP BY outOfStock;
```

### Identify Duplicate Product Names

```sql
SELECT 
    name,
    COUNT(sku_id) AS "number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;
```

This helps identify products that have multiple SKUs.

---

# 🧹 Data Cleaning

Before performing business analysis, the dataset is checked for invalid pricing values.

### Identify Products With Zero Prices

```sql
SELECT *
FROM zepto
WHERE mrp = 0
   OR discountedSellingPrice = 0;
```

### Remove Invalid MRP Records

```sql
DELETE FROM zepto
WHERE mrp = 0;
```

### Convert Prices Into the Correct Scale

```sql
UPDATE zepto
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;
```

This ensures that the price values are represented correctly before analysis.

---

# 📈 Business Analysis

## 1. Best Value Products

Identify products offering the highest discounts.

```sql
SELECT DISTINCT 
    name,
    mrp,
    discountPercent,
    discountedSellingPrice
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;
```

### Business Question

**Which products provide the highest discounts to customers?**

---

## 2. High-MRP Products That Are Out of Stock

```sql
SELECT DISTINCT 
    name,
    mrp,
    outOfStock
FROM zepto
WHERE outOfStock = TRUE
  AND mrp > 300
ORDER BY mrp DESC;
```

### Business Question

**Which expensive products are currently unavailable?**

This can help identify potentially important inventory gaps.

---

## 3. Estimated Revenue by Category

```sql
SELECT 
    category,
    SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESC;
```

### Business Question

**Which product categories have the highest estimated inventory value/revenue potential?**

> **Note:** This represents an **estimated revenue potential based on available inventory**, not actual historical sales revenue.

---

## 4. High-Priced Products With Low Discounts

```sql
SELECT DISTINCT 
    name,
    mrp,
    discountPercent
FROM zepto
WHERE mrp > 500
  AND discountPercent < 10;
```

### Business Question

**Which expensive products provide relatively low discounts?**

These products may be useful for pricing and promotional strategy analysis.

---

## 5. Categories With the Highest Average Discount

```sql
SELECT 
    category,
    ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;
```

### Business Question

**Which five categories offer the highest average discounts?**

This can help identify categories where aggressive discounting is being used.

---

## 6. Price Per Gram

```sql
SELECT DISTINCT
    name,
    weightInGms,
    discountedSellingPrice,
    ROUND(
        discountedSellingPrice / weightInGms,
        2
    ) AS per_gm_rate
FROM zepto
WHERE weightInGms > 100
ORDER BY per_gm_rate;
```

### Business Question

**Which products provide better value when comparing their price relative to weight?**

The analysis excludes products weighing 100 grams or less to avoid extreme price-per-gram values.

---

## 7. Product Weight Categorization

Products are classified into three groups based on weight.

```sql
SELECT DISTINCT
    name,
    weightInGms,
    CASE
        WHEN weightInGms < 1000 THEN 'Low'
        WHEN weightInGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category
FROM zepto;
```

### Weight Categories

| Weight        | Category |
| ------------- | -------- |
| < 1,000 g     | Low      |
| 1,000–4,999 g | Medium   |
| ≥ 5,000 g     | Bulk     |

This makes it easier to segment products based on their physical size.

---

## 8. Total Inventory Weight by Category

```sql
SELECT 
    category,
    SUM(weightInGms * availableQuantity) AS weight_per_category
FROM zepto
GROUP BY category
ORDER BY weight_per_category DESC;
```

### Business Question

**Which categories account for the largest amount of physical inventory?**

This can provide insights into warehouse, storage, and inventory management requirements.

---

# 💡 Key Business Insights

The analysis is designed to answer several practical business questions.

### Pricing

* Which products have the highest discounts?
* Which expensive products have low discounts?
* What is the price per gram of products?

### Inventory

* Which products are out of stock?
* Are high-value products unavailable?
* Which categories hold the most inventory by weight?

### Category Performance

* Which categories have the highest average discounts?
* Which categories have the highest estimated inventory revenue?

### Product Segmentation

* How can products be classified based on weight?
* Which products provide better value based on price-to-weight ratio?

---

# 🎯 Project Objectives

The main objectives of this project are:

1. **Explore** the Zepto product dataset.
2. **Identify and clean** missing or invalid data.
3. **Analyze pricing and discount strategies.**
4. **Evaluate inventory availability.**
5. **Estimate revenue potential by category.**
6. **Compare products using price-per-gram analysis.**
7. **Segment products based on weight.**
8. **Generate business-oriented insights using SQL.**

---

# 📚 SQL Skills Demonstrated

This project demonstrates the practical use of:

* Database and table creation
* Data validation
* Data cleaning
* Filtering with `WHERE`
* Aggregation with `GROUP BY`
* Filtering aggregated results with `HAVING`
* Sorting with `ORDER BY`
* Removing duplicates with `DISTINCT`
* Aggregate functions such as `COUNT`, `SUM`, and `AVG`
* Conditional logic using `CASE`
* Data transformation using `UPDATE`
* Data removal using `DELETE`
* Calculated columns
* Business-focused SQL analysis

---

# 🚀 Conclusion

This Zepto SQL project demonstrates how raw e-commerce inventory data can be transformed into meaningful business insights using SQL.

The analysis covers the complete workflow from **data exploration and cleaning to business analysis**, with a focus on pricing, discounts, inventory, product value, and category-level performance.

The project can be further extended by adding:

* Sales transaction data
* Customer information
* Order history
* Time-based sales analysis
* Profit margin analysis
* Customer segmentation
* Monthly revenue trends
* Inventory turnover analysis
* Advanced SQL techniques such as CTEs, window functions, and subqueries

---

## 👤 Author

**Tanmay Shevale**

SQL | Data Analysis | PostgreSQL

```
```
