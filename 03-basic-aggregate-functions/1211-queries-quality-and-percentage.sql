-- 1211. Queries Quality and Percentage
-- LeetCode SQL 50 | Basic Aggregate Functions | Easy
-- https://leetcode.com/problems/queries-quality-and-percentage/
-- Result: Accepted (14/14 test cases), Runtime 560 ms

-- Approach: per query_name, quality is AVG(rating / position). SUM(rating < 3)
-- counts poor queries; divide by COUNT(*) and scale to a percentage.
-- Rows with a NULL query_name are skipped.

SELECT query_name,
       ROUND(AVG(rating / position), 2) AS quality,
       ROUND(SUM(rating < 3) * 100 / COUNT(*), 2) AS poor_query_percentage
FROM Queries
WHERE query_name IS NOT NULL
GROUP BY query_name;
