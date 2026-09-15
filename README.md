# Zepto SQL Data Analysis Project

## 📌 Project Overview

This project focuses on analyzing Zepto product and inventory data using PostgreSQL.

The objective is to explore the dataset, clean inconsistent data, and generate business insights related to:

- Product pricing
- Discounts
- Inventory availability
- Product weight
- Category performance
- Estimated revenue
- Price per gram
- Inventory weight

---

## 🛠️ Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin

### SQL Concepts Used

- CREATE TABLE
- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- DISTINCT
- COUNT()
- SUM()
- AVG()
- ROUND()
- CASE
- UPDATE
- DELETE

---

## 📊 Dataset

The `zepto` table contains product-level information.

| Column | Description |
|---|---|
| `sku_id` | Unique SKU identifier |
| `category` | Product category |
| `name` | Product name |
| `mrp` | Maximum Retail Price |
| `discountPercent` | Discount percentage |
| `availableQuantity` | Available inventory |
| `discountedSellingPrice` | Selling price after discount |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Stock availability status |
| `quantity` | Product quantity |

---

# 🔍 Data Exploration

The project begins by exploring the dataset and checking its quality.

### Check total number of products

```sql
SELECT COUNT(*)
FROM zepto;
