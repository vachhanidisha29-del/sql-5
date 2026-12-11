
USE hrdb;

-- Query 1: Display unique student names (10 rows)
SELECT DISTINCT student_name
FROM class_marks;

-- Query 2: Display unique batch and subject pairs (9 rows)
SELECT DISTINCT batch, subject
FROM class_marks;


-- Q2. Leaderboard in descending order
SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC;

-- Q3. Top 5 Maths papers


SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE subject = 'Maths'
ORDER BY marks_out_of_100 DESC
LIMIT 5;

-- Q4. Page 2 of leaderboard and 3 lowest attendance papers
-- Query 1: Page 2 of the full leaderboard (rows 6–10)

SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC
LIMIT 5 OFFSET 5;


SELECT student_name, subject, attendance_pct
FROM class_marks
ORDER BY attendance_pct ASC
LIMIT 3;






