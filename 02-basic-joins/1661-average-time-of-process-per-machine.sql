-- 1661. Average Time of Process per Machine
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/average-time-of-process-per-machine/
-- Result: Accepted (9/9 test cases), Runtime 233 ms, beats 68.33%

-- Approach: self-join Activity, pairing each 'start' row with the
-- matching 'end' row for the same (machine_id, process_id). The
-- difference is one process's duration; average it per machine and
-- round to 3 decimal places.

SELECT s.machine_id,
       ROUND(AVG(e.timestamp - s.timestamp), 3) AS processing_time
FROM Activity s
JOIN Activity e
  ON s.machine_id = e.machine_id
 AND s.process_id = e.process_id
 AND s.activity_type = 'start'
 AND e.activity_type = 'end'
GROUP BY s.machine_id;
