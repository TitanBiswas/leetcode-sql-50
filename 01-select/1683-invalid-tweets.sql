-- 1683. Invalid Tweets
-- LeetCode SQL 50 | Select | Easy
-- https://leetcode.com/problems/invalid-tweets/
-- Result: Accepted, Runtime 499 ms, beats 93.08%

-- Approach: CHAR_LENGTH counts characters (LENGTH counts bytes), keep tweets over 15.

SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;
