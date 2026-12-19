-- 570. Managers with at Least 5 Direct Reports
-- LeetCode SQL 50 | Basic Joins | Medium
-- https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Result: Accepted (11/11 test cases), Runtime 312 ms

-- Approach: group Employee by managerId and keep managers with 5 or more
-- reports, then join back to Employee to get their names.

SELECT e.name
FROM Employee e
JOIN (
  SELECT managerId
  FROM Employee
  GROUP BY managerId
  HAVING COUNT(*) >= 5
) m ON e.id = m.managerId;
