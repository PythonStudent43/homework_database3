-- Задание 2 SELECT запросы
SELECT name, duration
FROM track
WHERE duration = (SELECT MAX(duration) FROM track);

SELECT name
FROM track
WHERE duration >= 210;

SELECT name
FROM collect
WHERE year BETWEEN 2018 AND 2020;

SELECT name
FROM musician
WHERE name NOT LIKE '% %';

SELECT name
FROM track
WHERE LOWER(name) LIKE '%мой%' OR LOWER(name) LIKE '%my%'


--Задание 3 SELECT запросы
SELECT g.name AS genre, COUNT(gm.musician_id) AS musician_count
FROM genre g
LEFT JOIN genre_musician gm ON g.id = gm.genre_id
GROUP BY g.id, g.name
ORDER BY musician_count DESC;

SELECT COUNT(t.id) AS track_count
FROM track t
JOIN album a ON t.album_id = a.id
WHERE a.year BETWEEN 2019 AND 2020;

SELECT a.name AS album, ROUND(AVG(t.duration), 2) AS avg_duration
FROM album a
LEFT JOIN track t ON a.id = t.album_id
GROUP BY a.id, a.name
ORDER BY avg_duration;

SELECT m.name
FROM musician m
WHERE m.id NOT IN(
	SELECT DISTINCT ma.musician_id
	FROM musician_album ma
	JOIN album a ON ma.album_id = a.id
	WHERE a.year = 2020
);

SELECT DISTINCT c.name AS collection_name
FROM collect c
JOIN track_collect tc ON c.id = tc.collect_id
JOIN track t ON tc.track_id = t.id
JOIN album a ON t.album_id = a.id
JOIN musician_album ma ON a.id = ma.album_id
JOIN musician m ON ma.musician_id = m.id
WHERE m.name = 'Chester Bennington';