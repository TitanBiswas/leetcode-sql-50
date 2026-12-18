-- 584. Find Customer Referee
-- LeetCode SQL 50 | Select | Easy
-- https://leetcode.com/problems/find-customer-referee/
-- Result: Accepted, Runtime 465 ms, beats 69.71%

-- Approach: "<> 2" alone drops NULL referees (NULL comparisons are unknown),
-- so NULL has to be checked explicitly.

SELECT name
FROM Customer
WHERE referee_id IS NULL OR referee_id <> 2;
