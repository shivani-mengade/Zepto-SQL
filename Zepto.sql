-- /* Q1. Find the top 10 best-value products based on the discount percentage. /*
SELECT distinct name,mrp, discountPercent
FROM zepto_v2
ORDER BY discountPercent DESC
LIMIT 10;

/* Q2.What are the Products with High MRP but Out of Stock /*
SELECT DISTINCT name,mrp
FROM zepto_v2
WHERE outOfStock = TRUE and mrp > 10
ORDER BY mrp DESC;

/* Q3.Calculate Estimated Revenue for each category /*
SELECT Category, SUM(discountedSellingPrice * availableQuantity) AS revenue
FROM zepto_v2
GROUP BY Category
ORDER BY revenue;

/* Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%. /*
SELECT DISTINCT name, mrp, discountPercent
FROM zepto_v2
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

/* Q5. Identify the top 5 categories offering the highest average discount percentage. /*
SELECT Category, ROUND(AVG(discountPercent),2) AS avgdiscountpercent
FROM zepto_v2
GROUP BY Category
ORDER BY avgdiscountPercent desc
LIMIT 5;

/* Q6. Find the price per gram for products above 100g and sort by best value. /*
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice / weightInGms, 2) AS pricepergram
FROM zepto_v2
WHERE weightInGms >= 100
ORDER BY pricepergram;

/* Q7.Group the products into categories like Low, Medium, Bulk. /*
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
WHEN weightInGms < 5000 THEN 'Medium'
ELSE 'Bulk'
END AS Weightcategory
FROM zepto_v2;

/* Q8.What is the Total Inventory Weight Per Category  /*
SELECT Category, SUM(weightInGms * availableQuantity) AS totalweight
FROM zepto_v2
GROUP BY Category
ORDER BY totalweight;


