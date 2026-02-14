CREATE TABLE IF NOT EXISTS genre(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL
);

CREATE TABLE IF NOT EXISTS musician(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL 
);

CREATE TABLE IF NOT EXISTS album(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    year INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS track(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    duration INTEGER NOT NULL,
    album_id INTEGER REFERENCES album(id) NOT NULL
);

CREATE TABLE IF NOT EXISTS collect(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    year INTEGER NOT NULL
);

CREATE TABLE genre_musician(
	musician_id INTEGER REFERENCES musician(id),
	genre_id INTEGER REFERENCES genre(id),
	PRIMARY KEY (genre_id, musician_id)
);

CREATE TABLE musician_album(
	musician_id INTEGER  REFERENCES musician(id),
	album_id INTEGER REFERENCES album(id),
	PRIMARY KEY (musician_id, album_id)
);

CREATE TABLE track_collect(
	track_id INTEGER REFERENCES track(id),
	collect_id INTEGER REFERENCES collect(id),
	PRIMARY KEY (track_id, collect_id)
);


-- Задаине 1 INSERT запросы
INSERT INTO musician(name)
VALUES
	('Chester Bennington'),
	('Matthew Tuck'),
	('Benjamin Burnley'),
	('Jeris Johnson'),
	('Muse');

INSERT INTO genre (name)
VALUES
	('Nu metal'),
	('Melodic Metalcore'),
	('Alternative Rock'),
	('Rap rock');

INSERT INTO album (name, year)
VALUES
	('Hybrid Theory', 2000),
	('Meteora', 2003),
	('The Poison', 2005),
	('Phobia', 2006),
	('I Dont Care', 2020),
	('Simulation Theory', 2018);

INSERT INTO track (name, duration, album_id)
VALUES
	('Papercut', 185, 1),
	('One Step Closer', 157, 1),
	('Numb', 188, 2),
	('My December', 260, 2),
	('Tears Dont Fall', 348, 3),
	('My Fist Your Mouth', 187, 3),
	('The Diary Of Jane', 200, 4),
	('Breath', 218, 4),
	('I Dont Care', 150, 5),
	('My Way', 210, 5),
	('Pressure', 210, 6),
	('Short Song', 210, 5);

INSERT INTO collect (name, year)
VALUES
	('Best Of 2000s', 2018),
	('Rock Classic', 2019),
	('New Era', 2020),
	('Metal Masters', 2021),
	('Chester Tribute', 2020);

INSERT INTO genre_musician (musician_id, genre_id)
VALUES
	(1, 1), (1, 3),
	(2, 2),
	(3, 3), (3, 4),
	(4, 4),
	(5, 3);

INSERT INTO musician_album(musician_id, album_id)
VALUES
	(1, 1), (1, 2),
	(2, 3),
	(3, 4),
	(4, 5),
	(5, 6);

INSERT INTO track_collect(track_id, collect_id)
VALUES
	(3, 1), (4, 1),
	(5, 2), (6, 2),
	(1, 3), (10, 3),
	(7, 4),
	(3, 5), (4, 5), (5, 5);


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