-- 1934. Confirmation Rate
-- LeetCode SQL 50 | Basic Joins | Medium
-- https://leetcode.com/problems/confirmation-rate/
-- Result: Accepted (14/14 test cases), Runtime 528 ms

-- Approach: LEFT JOIN Confirmations to every signup. AVG(action = 'confirmed')
-- gives the share of confirmed messages per user; IFNULL turns users
-- with no messages into 0. Round to 2 decimals.

SELECT s.user_id,
       ROUND(IFNULL(AVG(c.action = 'confirmed'), 0), 2) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
  ON s.user_id = c.user_id
GROUP BY s.user_id;
