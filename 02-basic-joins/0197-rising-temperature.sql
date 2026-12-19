-- 197. Rising Temperature
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/rising-temperature/
-- Result: Accepted (15/15 test cases), Runtime 449 ms

-- Approach: self-join Weather so each row is paired with the row from the
-- previous day (DATEDIFF = 1), then keep the ids whose temperature is
-- higher than the day before.

SELECT w1.id
FROM Weather w1
JOIN Weather w2
  ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature;
