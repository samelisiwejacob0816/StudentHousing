SELECT b.name AS building_name, AVG (r.rent) AS average_rent
FROM Room r
JOIN Building b ON r.building_id = b.building_id
GROUP BY b.building_id;