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

