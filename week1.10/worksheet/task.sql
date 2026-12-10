-- W1
SELECT membership, COUNT(*) AS trips, ROUND(SUM(COST), 2) AS total_cost
FROM trips t
JOIN members m ON t.member_id = m.member_id
GROUP BY membership 
ORDER BY trips DESC; 
-- W2
SELECT first_name, last_name, COUNT(*) AS trips
FROM trips total_cost
JOIN members m ON t.member_id = m.member_id
GROUP BY m.member_id
HAVING COUNT(*) > 10
ORDER BY trips DESC, last_name;
-- W3
SELECT trip_id, last_name, name, duration_mins
FROM trips total_cost
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE duration_mins > 60
ORDER BY duration_mins DESC;
-- W4
SELECT name, COUNT(*) AS trips
FROM trips t
JOIN stations s ON t,start_station = s.station_id
WHERE start_time LIKE '2026-11%'
GROUP BY s.station_id
HAVING COUNT(*) > 5 
ORDER BY TRIPS DESC, name;
-- W5
SELECT last_name, ROUND(SUM(COST), 2) AS total_cost
FROM trips t 
JOIN members m ON t.member_id = m.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE bike_type = 'electric'
GROUP BY m.member_id 
HAVING SUM(cost) > 50
ORDER BY total DESC;
