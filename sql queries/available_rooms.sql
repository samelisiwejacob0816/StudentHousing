SELECT b.name AS building_name, r.room_number,  r.rent
FROM Room r
JOIN Building b ON r.building_id = b.building_id
Where r.availability =1;
