-- ============================================
-- Netflix Data Analysis Project
-- SQL Queries File
-- ============================================


-- ============================================
-- 1. DATA TRANSFORMATION (NORMALIZATION)
-- ============================================

-- Create normalized genre/category table
CREATE TABLE netflix_data.netflix_listed_in AS
SELECT show_id, category
FROM (
    SELECT show_id, listed_in_1 AS category FROM netflix_data.listedin
    UNION
    SELECT show_id, listed_in_2 AS category FROM netflix_data.listedin
    UNION
    SELECT show_id, listed_in_3 AS category FROM netflix_data.listedin
) a
WHERE category IS NOT NULL;


-- Create normalized countries table
CREATE TABLE netflix_data.countries_released AS
SELECT show_id, country
FROM (
    SELECT show_id, country_1 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_2 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_3 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_4 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_5 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_6 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_7 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_8 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_9 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_10 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_11 AS country FROM netflix_data.country
    UNION
    SELECT show_id, country_12 AS country FROM netflix_data.country
) a
WHERE country IS NOT NULL;


-- Create normalized directors table
CREATE TABLE netflix_data.netflix_directors AS
SELECT show_id, director
FROM (
    SELECT show_id, director_1 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_2 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_3 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_4 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_5 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_6 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_7 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_8 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_9 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_10 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_11 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_12 AS director FROM netflix_data.directors
    UNION
    SELECT show_id, director_13 AS director FROM netflix_data.directors
) a
WHERE director IS NOT NULL;


-- Create normalized cast table
CREATE TABLE netflix_data.netflix_cast AS
SELECT show_id, cast_name
FROM (
    SELECT show_id, cast_1 AS cast_name FROM netflix_data.cast
    UNION SELECT show_id, cast_2 FROM netflix_data.cast
    UNION SELECT show_id, cast_3 FROM netflix_data.cast
    UNION SELECT show_id, cast_4 FROM netflix_data.cast
    UNION SELECT show_id, cast_5 FROM netflix_data.cast
    UNION SELECT show_id, cast_6 FROM netflix_data.cast
    UNION SELECT show_id, cast_7 FROM netflix_data.cast
    UNION SELECT show_id, cast_8 FROM netflix_data.cast
    UNION SELECT show_id, cast_9 FROM netflix_data.cast
    UNION SELECT show_id, cast_10 FROM netflix_data.cast
    UNION SELECT show_id, cast_11 FROM netflix_data.cast
    UNION SELECT show_id, cast_12 FROM netflix_data.cast
    UNION SELECT show_id, cast_13 FROM netflix_data.cast
    UNION SELECT show_id, cast_14 FROM netflix_data.cast
    UNION SELECT show_id, cast_15 FROM netflix_data.cast
    UNION SELECT show_id, cast_16 FROM netflix_data.cast
    UNION SELECT show_id, cast_17 FROM netflix_data.cast
    UNION SELECT show_id, cast_18 FROM netflix_data.cast
    UNION SELECT show_id, cast_19 FROM netflix_data.cast
    UNION SELECT show_id, cast_20 FROM netflix_data.cast
    UNION SELECT show_id, cast_21 FROM netflix_data.cast
    UNION SELECT show_id, cast_22 FROM netflix_data.cast
    UNION SELECT show_id, cast_23 FROM netflix_data.cast
    UNION SELECT show_id, cast_24 FROM netflix_data.cast
    UNION SELECT show_id, cast_25 FROM netflix_data.cast
    UNION SELECT show_id, cast_26 FROM netflix_data.cast
    UNION SELECT show_id, cast_27 FROM netflix_data.cast
    UNION SELECT show_id, cast_28 FROM netflix_data.cast
    UNION SELECT show_id, cast_29 FROM netflix_data.cast
    UNION SELECT show_id, cast_30 FROM netflix_data.cast
    UNION SELECT show_id, cast_31 FROM netflix_data.cast
    UNION SELECT show_id, cast_32 FROM netflix_data.cast
    UNION SELECT show_id, cast_33 FROM netflix_data.cast
    UNION SELECT show_id, cast_34 FROM netflix_data.cast
    UNION SELECT show_id, cast_35 FROM netflix_data.cast
    UNION SELECT show_id, cast_36 FROM netflix_data.cast
    UNION SELECT show_id, cast_37 FROM netflix_data.cast
    UNION SELECT show_id, cast_38 FROM netflix_data.cast
    UNION SELECT show_id, cast_39 FROM netflix_data.cast
    UNION SELECT show_id, cast_40 FROM netflix_data.cast
    UNION SELECT show_id, cast_41 FROM netflix_data.cast
    UNION SELECT show_id, cast_42 FROM netflix_data.cast
    UNION SELECT show_id, cast_43 FROM netflix_data.cast
    UNION SELECT show_id, cast_44 FROM netflix_data.cast
    UNION SELECT show_id, cast_45 FROM netflix_data.cast
    UNION SELECT show_id, cast_46 FROM netflix_data.cast
    UNION SELECT show_id, cast_47 FROM netflix_data.cast
    UNION SELECT show_id, cast_48 FROM netflix_data.cast
    UNION SELECT show_id, cast_49 FROM netflix_data.cast
    UNION SELECT show_id, cast_50 FROM netflix_data.cast
) a
WHERE cast_name IS NOT NULL;


-- ============================================
-- 2. ANALYSIS QUERIES
-- ============================================

-- Movies vs TV Shows
SELECT type, COUNT(*) AS total_titles
FROM netflix_data.netflix_titles
GROUP BY type;


-- Shows by Rating
SELECT rating, COUNT(*) AS total_titles
FROM netflix_data.netflix_titles
GROUP BY rating
ORDER BY total_titles DESC;


-- Top 10 Genres
SELECT category, COUNT(*) AS total_titles
FROM netflix_data.netflix_listed_in
GROUP BY category
ORDER BY total_titles DESC
LIMIT 10;


-- Top 10 Countries
SELECT country, COUNT(*) AS total_titles
FROM netflix_data.countries_released
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;


-- Content by Release Year
SELECT release_year, COUNT(*) AS total_titles
FROM netflix_data.netflix_titles
GROUP BY release_year
ORDER BY release_year;


-- ============================================
-- 3. JOIN QUERIES (ADVANCED)
-- ============================================

-- Titles with Directors
SELECT n.title, d.director
FROM netflix_data.netflix_titles n
JOIN netflix_data.netflix_directors d
ON n.show_id = d.show_id;


-- Titles with Cast
SELECT n.title, c.cast_name
FROM netflix_data.netflix_titles n
JOIN netflix_data.netflix_cast c
ON n.show_id = c.show_id;


-- Titles with Country
SELECT n.title, cr.country
FROM netflix_data.netflix_titles n
JOIN netflix_data.countries_released cr
ON n.show_id = cr.show_id;


-- ============================================
-- END OF SQL FILE
-- ============================================
