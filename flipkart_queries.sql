-- ============================================================
-- Flipkart Discount Strategy Analysis - SQL Queries
-- ============================================================

USE FlipkartAnalysis;

-- Query 1: Category-wise discount summary
-- Shows average discount % and total ₹ discount given, by category
-- Filtered to categories with 30+ products for reliable averages
SELECT 
    main_category,
    COUNT(*) AS product_count,
    AVG(discount_percent) AS avg_discount_percent,
    SUM(discount_amount) AS total_discount_given
FROM flipkart_products
GROUP BY main_category
HAVING COUNT(*) >= 30
ORDER BY total_discount_given DESC;

-- Query 2: Top 10 individual products by total ₹ discount given
-- Identifies specific high-impact products, not just category averages
SELECT TOP 10
    product_name,
    main_category,
    retail_price,
    discounted_price,
    discount_amount
FROM flipkart_products
ORDER BY discount_amount DESC;

-- Query 3: Jewellery price-tier breakdown
-- Supports the recommendation to move from flat to tiered discounting
SELECT 
    CASE 
        WHEN retail_price < 1000 THEN 'Low (<1000)'
        WHEN retail_price BETWEEN 1000 AND 5000 THEN 'Mid (1000-5000)'
        ELSE 'High (>5000)'
    END AS price_tier,
    COUNT(*) AS product_count,
    AVG(discount_percent) AS avg_discount_percent,
    SUM(discount_amount) AS total_discount_given
FROM flipkart_products
WHERE main_category = 'Jewellery'
GROUP BY 
    CASE 
        WHEN retail_price < 1000 THEN 'Low (<1000)'
        WHEN retail_price BETWEEN 1000 AND 5000 THEN 'Mid (1000-5000)'
        ELSE 'High (>5000)'
    END
ORDER BY total_discount_given DESC;
