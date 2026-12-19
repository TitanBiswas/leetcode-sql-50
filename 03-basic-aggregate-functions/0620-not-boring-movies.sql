-- 620. Not Boring Movies
-- LeetCode SQL 50 | Basic Aggregate Functions | Easy
-- https://leetcode.com/problems/not-boring-movies/
-- Result: Accepted (11/11 test cases), Runtime 221 ms

-- Approach: filter to odd ids whose description is not 'boring' and sort by
-- rating, highest first.

SELECT *
FROM Cinema
WHERE id % 2 = 1
  AND description <> 'boring'
ORDER BY rating DESC;
