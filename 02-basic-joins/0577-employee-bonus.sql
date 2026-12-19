-- 577. Employee Bonus
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/employee-bonus/
-- Result: Accepted (21/21 test cases), Runtime 1106 ms

-- Approach: LEFT JOIN Bonus so employees with no bonus row are kept (bonus is
-- NULL), then keep rows where the bonus is under 1000 or missing.

SELECT e.name, b.bonus
FROM Employee e
LEFT JOIN Bonus b
  ON e.empId = b.empId
WHERE b.bonus < 1000 OR b.bonus IS NULL;
