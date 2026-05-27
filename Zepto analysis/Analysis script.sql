drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,1),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
)

--DATA EXPLORATION

SELECT COUNT (*) FROM zepto;

SELECT * FROM zepto
LIMIT 10;

SELECT * FROM zepto
WHERE name IS NULL
OR
category IS NULL
OR
mrp IS NULL
OR
discountpercent IS NULL
OR
availablequantity IS NULL
OR
discountedsellingprice IS NULL
OR
weightingms IS NULL
OR
outofstock IS NULL
OR 
quantity IS NULL;


SELECT DISTINCT category
FROM zepto
ORDER BY category;

SELECT outofstock, COUNT(sku_id)
FROM zepto
GROUP BY outofstock;

SELECT name, COUNT(sku_id) as "number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

--CLEANING

SELECT * FROM zepto
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE FROM zepto
WHERE MRP = 0;

UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;


--BEST VALUE PRODUCT

SELECT DISTINCT  name, mrp, discountPercent, discountedsellingprice
FROM zepto
	ORDER BY discountPercent DESC
LIMIT 10;

--prd with high mrp but out of stock
SELECT DISTINCT name, mrp, outofstock
FROM zepto
WHERE outofstock = TRUE AND mrp > 300
ORDER BY mrp DESC;


-- ESTIMATED REVENUE FRO EACH CATRGORY
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

-- mrp > 500 and discounti is less thn 10%

SELECT DISTINCT name, mrp, discountpercent
FROM zepto
WHERE mrp> 500 AND discountpercent < 10;

-- TOP 5 CATEGORY WITH HIGHEST AVG DISCOUNT %
SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY AVG_DISCOUNT DESC
LIMIT 5;

-- PRICE PER GRAM

SELECT DISTINCT name, weightingms, discountedsellingprice,
ROUND(discountedsellingprice/weightingms,2) AS per_gm_rate
FROM zepto
WHERE weightingms > 100
ORDER BY per_gm_rate;

--CETEGORISE INTO LOW MEDIUM N BULK BASED ON WEIGHT

SELECT DISTINCT name, weightingms,
CASE WHEN weightingms < 1000 THEN 'low'
	WHEN weightingms < 5000 THEN 'medium'
	ELSE 'bulk'
	END AS weight_category
FROM zepto;

-- TOTAL INVENTORY WEIGHT PER CATEOGRY

SELECT category,
SUM(weightingms * availablequantity) AS weight_percategory
FROM zepto
GROUP BY category
ORDER BY weight_percategory DESC;
