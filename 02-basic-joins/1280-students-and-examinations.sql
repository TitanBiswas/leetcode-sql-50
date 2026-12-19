-- 1280. Students and Examinations
-- LeetCode SQL 50 | Basic Joins | Easy
-- https://leetcode.com/problems/students-and-examinations/
-- Result: Accepted (15/15 test cases), Runtime 841 ms

-- Approach: CROSS JOIN Students with Subjects to get every student-subject
-- pair, LEFT JOIN Examinations on both keys, and COUNT the matched exam
-- rows (0 when none). Order by student_id and subject_name.

SELECT s.student_id, s.student_name, sub.subject_name,
       COUNT(e.subject_name) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations e
  ON s.student_id = e.student_id
 AND sub.subject_name = e.subject_name
GROUP BY s.student_id, s.student_name, sub.subject_name
ORDER BY s.student_id, sub.subject_name;
