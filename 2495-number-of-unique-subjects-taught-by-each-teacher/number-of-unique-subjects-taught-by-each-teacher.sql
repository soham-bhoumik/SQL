/* Write your T-SQL query statement below */
SELECT 
teacher_id,
COUNT(*) AS cnt
FROM(
SELECT 
teacher_id,
subject_id
FROM Teacher
GROUP BY teacher_id,subject_id)t
GROUP BY teacher_id