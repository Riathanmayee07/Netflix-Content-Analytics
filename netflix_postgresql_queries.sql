SELECT datname
FROM pg_database;

SELECT COUNT(*) FROM netflix;

SELECT type, COUNT(*)
FROM netflix
GROUP BY type;

SELECT country, COUNT(*)
FROM netflix
GROUP BY country
ORDER BY COUNT(*) DESC
LIMIT 10;

SELECT rating, COUNT(*)
FROM netflix
GROUP BY rating;

SELECT release_year, COUNT(*)
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- 1. Total number of Netflix titles
SELECT COUNT(*) AS total_titles
FROM netflix;

-- 2. Movies vs TV Shows
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

-- 3. Top 10 countries with the most content
SELECT country, COUNT(*) AS total_titles
FROM netflix
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 4. Top 10 directors by number of titles
SELECT director, COUNT(*) AS total_titles
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;

-- 5. Top 10 cast members by number of titles
SELECT cast, COUNT(*) AS total_titles
FROM netflix
WHERE cast IS NOT NULL
GROUP BY cast
ORDER BY total_titles DESC
LIMIT 10;

-- 6. Rating distribution
SELECT rating, COUNT(*) AS total
FROM netflix
GROUP BY rating
ORDER BY total DESC;

-- 7. Titles released each year
SELECT release_year, COUNT(*) AS total_titles
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- 8. Titles added each year
SELECT year_added, COUNT(*) AS total_titles
FROM netflix
GROUP BY year_added
ORDER BY year_added;

-- 9. Titles added each month
SELECT month_added, COUNT(*) AS total_titles
FROM netflix
GROUP BY month_added
ORDER BY month_added;

-- 10. Average duration by type
SELECT type, ROUND(AVG(duration),2) AS avg_duration
FROM netflix
GROUP BY type;

-- 11. Maximum duration
SELECT MAX(duration) AS longest_title
FROM netflix;

-- 12. Minimum duration
SELECT MIN(duration) AS shortest_title
FROM netflix;

-- 13. Top 10 longest titles
SELECT title, duration
FROM netflix
ORDER BY duration DESC
LIMIT 10;

-- 14. Top 10 shortest titles
SELECT title, duration
FROM netflix
ORDER BY duration
LIMIT 10;

-- 15. Average rating by release year
SELECT release_year,
ROUND(AVG(rating),2) AS avg_rating
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- 16. Average duration by country
SELECT country,
ROUND(AVG(duration),2) AS avg_duration
FROM netflix
GROUP BY country
ORDER BY avg_duration DESC;

-- 17. Number of titles for each year and type
SELECT year_added,type,
COUNT(*) AS total
FROM netflix
GROUP BY year_added,type
ORDER BY year_added;

-- 18. Number of titles by rating and type
SELECT rating,type,
COUNT(*) AS total
FROM netflix
GROUP BY rating,type
ORDER BY rating;

-- 19. Number of movies
SELECT COUNT(*)
FROM netflix
WHERE type='MOVIE';

-- 20. Number of TV Shows
SELECT COUNT(*)
FROM netflix
WHERE type='TV SHOW';

-- 21. Titles with rating 18
SELECT title
FROM netflix
WHERE rating=18;

-- 22. Content released after 2020
SELECT title,release_year
FROM netflix
WHERE release_year>=2020;

-- 23. Content before 2000
SELECT title,release_year
FROM netflix
WHERE release_year<2000;

-- 24. Top countries by average rating
SELECT country,
ROUND(AVG(rating),2) AS avg_rating
FROM netflix
GROUP BY country
ORDER BY avg_rating DESC
LIMIT 10;

-- 25. Directors with more than 5 titles
SELECT director,
COUNT(*) AS total_titles
FROM netflix
WHERE director IS NOT NULL
GROUP BY director
HAVING COUNT(*)>5
ORDER BY total_titles DESC;

-- 26. Average duration by release year
SELECT release_year,
ROUND(AVG(duration),2) AS avg_duration
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- 27. Number of titles added each day
SELECT day_added,
COUNT(*) AS total_titles
FROM netflix
GROUP BY day_added
ORDER BY day_added;

-- 28. Top 20 titles by duration
SELECT title,duration
FROM netflix
ORDER BY duration DESC
LIMIT 20;

-- 29. Total content from each country
SELECT country,
COUNT(*) AS total
FROM netflix
GROUP BY country
ORDER BY total DESC;

-- 30. Release year range
SELECT
MIN(release_year) AS earliest_release,
MAX(release_year) AS latest_release
FROM netflix;

-- 31. Average rating of Movies vs TV Shows
SELECT type,
ROUND(AVG(rating),2) AS avg_rating
FROM netflix
GROUP BY type;

-- 32. Top release years with most content
SELECT release_year,
COUNT(*) AS total
FROM netflix
GROUP BY release_year
ORDER BY total DESC
LIMIT 10;

-- 33. Count of titles by rating greater than 13
SELECT COUNT(*) AS adult_content
FROM netflix
WHERE rating>=13;

-- 34. Average duration of content after 2015
SELECT ROUND(AVG(duration),2)
FROM netflix
WHERE release_year>=2015;

-- 35. Titles sorted alphabetically
SELECT title
FROM netflix
ORDER BY title;