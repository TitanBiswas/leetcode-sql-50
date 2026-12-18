-- 1581. Customer Who Visited but Did Not Make Any Transactions
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- Result: Accepted, Runtime 1499 ms, beats 56.95%

-- Approach: LEFT JOIN visits to transactions; visits with no match have a
-- NULL transaction_id. Count those visits per customer.

SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;
