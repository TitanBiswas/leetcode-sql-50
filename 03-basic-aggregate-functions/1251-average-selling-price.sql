-- 1251. Average Selling Price
-- LeetCode SQL 50 | Basic Aggregate Functions | Easy
-- https://leetcode.com/problems/average-selling-price/
-- Result: Accepted (19/19 test cases), Runtime 653 ms

-- Approach: LEFT JOIN UnitsSold to the price period that contains each
-- purchase date. Weighted average = SUM(price * units) / SUM(units);
-- products with no sales get 0 through IFNULL.

SELECT p.product_id,
       IFNULL(ROUND(SUM(p.price * u.units) / SUM(u.units), 2), 0) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
  ON p.product_id = u.product_id
 AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;
