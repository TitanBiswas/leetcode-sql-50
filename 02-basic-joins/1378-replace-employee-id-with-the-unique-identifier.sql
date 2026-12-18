-- 1378. Replace Employee ID With The Unique Identifier
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- Result: Accepted, Runtime 1271 ms, beats 60.14%

-- Approach: LEFT JOIN keeps employees with no unique ID; their unique_id
-- comes back as NULL, which is what the problem expects.

SELECT u.unique_id, e.name
FROM Employees e
LEFT JOIN EmployeeUNI u ON e.id = u.id;
