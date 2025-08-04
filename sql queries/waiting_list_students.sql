SELECT *
FROM Student
Where student_id NOT IN (SELECT student_id FROM Contract);