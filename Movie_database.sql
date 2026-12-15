show databases;
USE project_movie_database;

-- a) Get all data about movies
SELECT *
FROM movies;


-- b) Get all data about directors
SELECT *
FROM directors;

-- c) Check how many movies are present in IMDB.
SELECT COUNT(id) AS total_movies
FROM movies
WHERE id IS NOT NULL;

-- d)	Find these 3 directors: James Cameron ; Luc Besson ; John Woo
SELECT *
FROM directors
WHERE name IN (
    'James Cameron',
    'Luc Besson',
    'John Woo'
);

-- e)	Find all directors with name starting with S.
SELECT *
FROM directors
WHERE name LIKE 'S%';

-- f)	Count female directors.
SELECT COUNT(*) AS total_female_directors
FROM directors
WHERE gender = 2;

-- g)	Find the name of the 10th first women directors?
SELECT name
FROM directors
WHERE gender = 2
ORDER BY name ASC
LIMIT 10;

-- h)	What are the 3 most popular movies?
SELECT original_title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- i)	What are the 3 most bankable movies?
SELECT
    original_title,
    budget,
    revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;

-- j)	What is the most awarded average vote since the January 1st, 2000?
SELECT
    original_title,
    release_date,
    vote_average
FROM movies
WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC
LIMIT 1;

-- k) Which movie(s) were directed by Brenda Chapman?

SELECT
    m.original_title AS movie_name,
    d.name AS director_name
FROM directors d
LEFT JOIN movies m
    ON d.id = m.director_id
WHERE d.name = 'Brenda Chapman';

-- l)	Which director made the most movies?
SELECT
    directors.name,
    COUNT(movies.id) AS total_movies
FROM movies
JOIN directors
    ON movies.director_id = directors.id
GROUP BY directors.id, directors.name
ORDER BY total_movies DESC
LIMIT 1;

-- m)	Which director is the most bankable?
SELECT
    directors.name,
    SUM(movies.revenue) AS total_revenue
FROM movies
JOIN directors
    ON movies.director_id = directors.id
GROUP BY directors.id, directors.name
ORDER BY total_revenue DESC
LIMIT 1;