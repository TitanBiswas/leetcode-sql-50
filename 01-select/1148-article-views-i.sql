-- 1148. Article Views I
-- LeetCode SQL 50 | Select | Easy
-- https://leetcode.com/problems/article-views-i/
-- Result: Accepted, Runtime 376 ms, beats 84.22%

-- Approach: authors who viewed their own article have author_id = viewer_id;
-- DISTINCT removes repeat views, then sort ascending.

SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;
