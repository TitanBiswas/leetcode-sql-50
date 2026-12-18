-- 1757. Recyclable and Low Fat Products
-- LeetCode SQL 50 | Select | Easy
-- https://leetcode.com/problems/recyclable-and-low-fat-products/
-- Result: Accepted, Runtime 538 ms, beats 61.75%

-- Approach: filter rows where both flags are 'Y'.

SELECT product_id
FROM Products
WHERE low_fats = 'Y' AND recyclable = 'Y';
