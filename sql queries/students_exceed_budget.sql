SELECT s.name, s.max_budget, r.rent
FROM Student s
JOIN Contract c ON s.student_id = c.student_id
JOIN Room r ON c.room_id = r.room_id
WHERE r.rent > s.max_budget;