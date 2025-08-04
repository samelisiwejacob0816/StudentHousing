SELECT s.*
FROM Student s
JOIN Contract c ON  s.student_id = c.student_id
JOIN Room r ON c.room_id = r.room_id
JOIN Building b ON r.building_id = b.building_id
WHERE b.name = 'Sunrise Residence';
