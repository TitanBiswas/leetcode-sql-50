-- 1068. Product Sales Analysis I
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/product-sales-analysis-i/
-- Result: Accepted, Runtime 1258 ms, beats 67.43%

-- Approach: inner join each sale to its product to get the product name.

SELECT p.product_name, s.year, s.price
FROM Sales s
JOIN Product p ON s.product_id = p.product_id;
