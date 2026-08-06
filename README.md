

Readme · MD
Flipkart Discount Strategy Analysis
Beyond the Discount % — Uncovering Real Revenue Leakage by Category
Business Problem
Flipkart applies discounts across thousands of products daily. Discount percentage alone is a misleading metric — a high % discount on a cheap item costs far less than a moderate % discount on an expensive item. This project identifies where the business is actually losing the most money to discounting, and recommends a fix.

Dataset
Source: Flipkart E-commerce Sample Dataset (Kaggle, 20,000 products)
Key columns used: product_name, product_category_tree, retail_price, discounted_price
Tools Used
Python (Pandas) — data cleaning, feature engineering, exploratory analysis
SQL (SQL Server) — category and price-tier level aggregation queries
Power BI — interactive dashboard and business-facing visualization
Approach
Data Cleaning: Extracted top-level product category from a nested category tree string; handled 2 missing category rows and 80 rows with missing price data.
Feature Engineering: Calculated discount_percent and discount_amount (actual ₹ discounted) per product.
Analysis: Grouped by category to compare discount % vs. total ₹ discount given — found these two metrics tell very different stories.
Root Cause: Jewellery emerged as the #1 category by total ₹ discounted (₹74L+), despite only a moderate average discount % — driven by high product volume (3,522 items) combined with high average price (₹7,662).
Deeper Dive: Broke Jewellery into price tiers (Low/Mid/High) — found high-value jewellery items (>₹5,000) alone account for ₹59L of the ₹74L total, at a much lower average discount % than lower-value items.
Recommendation: Move from flat category-wide discounting to tiered discounting by price segment.
Files in This Repo
flipkart_analysis.ipynb — Python data cleaning & analysis notebook
flipkart_queries.sql — SQL queries recreating the core analysis
Flipkart_Discount_Analysis.pbix — Power BI dashboard
<img width="1430" height="906" alt="Screenshot 2026-08-06 215755" src="https://github.com/user-attachments/assets/c192f025-a058-48e2-a24d-5c51e5a1bd0d" />
— static preview of the dashboard
PROJECT_REPORT.md — full write-up with findings and recommendations
Key Finding
Jewellery drives the highest total discount value (₹74L+) due to high price points combined with high product volume — despite only a moderate average discount %. High-value jewellery items (>₹5,000) alone account for ₹59L of this, discounted at just 25% on average, while representing the largest single rupee exposure in the dataset.

Recommendation
Implement tiered discounting within high-value categories like Jewellery, rather than a flat category-wide discount rate — protecting margin on expensive items while retaining deeper discounts on lower-value items where the business impact is minimal.


