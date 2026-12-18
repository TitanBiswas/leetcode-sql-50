-- 595. Big Countries
-- LeetCode SQL 50 | Select | Easy
-- https://leetcode.com/problems/big-countries/
-- Result: Accepted, Runtime 571 ms, beats 5.03%

-- Approach: a country is big if either threshold is met, so OR the two conditions.

SELECT name, population, area
FROM World
WHERE area >= 3000000 OR population >= 25000000;
