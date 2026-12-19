-- 1633. Percentage of Users Attended a Contest
-- LeetCode SQL 50 | Basic Aggregate Functions | Easy
-- https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- Result: Accepted (14/14 test cases), Runtime 834 ms

-- Approach: per contest, divide distinct registered users by the total number
-- of users (scalar subquery), times 100, rounded to 2 decimals. Sort by
-- percentage desc, then contest_id asc.

SELECT contest_id,
       ROUND(COUNT(DISTINCT user_id) * 100 / (SELECT COUNT(*) FROM Users), 2) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id ASC;
