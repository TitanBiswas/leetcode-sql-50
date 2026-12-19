-- 1075. Project Employees I
-- LeetCode SQL 50 | Basic Aggregate Functions | Easy
-- https://leetcode.com/problems/project-employees-i/
-- Result: Accepted (8/8 test cases), Runtime 430 ms

-- Approach: join Project to Employee and average experience_years per
-- project, rounded to 2 decimals.

SELECT p.project_id,
       ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p
JOIN Employee e
  ON p.employee_id = e.employee_id
GROUP BY p.project_id;
