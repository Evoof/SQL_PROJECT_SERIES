# Project 06: Movie Streaming Analysis

**Level:** Intermediate

## Overview
You have just joined a movie streaming platform as a data analyst. The content team wants to know which genres and movies viewers love, how watching habits differ between subscription plans, which users and movies are inactive, and how often viewers finish what they start. This project has **three related tables**, so you will practise joining them. You will set up the database, clean the data, explore it, and answer 10 business questions using SQL. It is a friendly step up for anyone who has finished the beginner projects.

## Skills Covered
`JOIN` · `LEFT JOIN` · `UNION ALL` · `GROUP BY` · `ORDER BY` · `LIMIT` · `CASE WHEN` · `EXTRACT` · `COALESCE` · `UPDATE` · `DELETE`

## Dataset
Three CSV files, all in this folder:
- [`users.csv`](./users.csv): 250 users
- [`movies.csv`](./movies.csv): 60 movies
- [`watch_history.csv`](./watch_history.csv): 5,000 viewing sessions during 2025

**How the tables connect**

```
users (user_id)  →  watch_history (user_id, movie_id)  ←  movies (movie_id)
```

Each row in `watch_history` links one user to one movie.

### users
| Column | Description |
|--------|-------------|
| user_id | Unique ID for each user |
| user_name | Full name |
| gender | Male or Female |
| age | Age of the user |
| city | City where the user lives |
| plan | Subscription plan: Free, Basic or Premium |
| signup_date | Date the user signed up |

### movies
| Column | Description |
|--------|-------------|
| movie_id | Unique ID for each movie |
| title | Movie title |
| genre | Action, Comedy, Drama, Romance, Thriller, Horror, Documentary or Animation |
| release_year | Year the movie was released |
| duration_mins | Length of the movie in minutes |
| language | Language of the movie |

### watch_history
| Column | Description |
|--------|-------------|
| watch_id | Unique ID for each viewing session |
| user_id | The user who watched |
| movie_id | The movie that was watched |
| watch_date | Date of the session |
| minutes_watched | Minutes the user watched in that session |
| device | Phone, TV, Laptop or Tablet |
| user_rating | Rating from 1 to 5 (can be empty) |

> **Note:** `user_rating` is empty when the viewer did not rate the movie. This is normal, so do not delete those rows.

## Objectives
1. **Set up the database:** Create `p6_streaming_db` and the three tables. Link them using primary and foreign keys, then import the CSVs in the right order (users, movies, watch_history).
2. **Data exploration:** Find the number of rows in each table, the genres and the subscription plans.
3. **Data cleaning:** Find missing values. Label users with a missing city as `Unknown`, and delete viewing sessions with missing `minutes_watched`.
4. **Business analysis:** Use joins to answer the business questions below.

## Business Questions
1. Write a query to find the number of times movies were watched and the total minutes watched for each genre, most watched first.
2. Write a query to find the 10 most watched movies (show title, genre and number of times watched).
3. Write a query to find the average minutes watched per session for each subscription plan.
4. Write a query to find the total minutes watched in each city, highest first.
5. Write a query to find the average user rating for each genre, highest rated first (only count watches that have a rating).
6. Write a query to find the users who have never watched a movie.
7. Write a query to find the movies that nobody has watched.
8. Write a query to find the top 5 users based on total minutes watched (show name, plan and total minutes).
9. Write a query to find the number of times movies were watched in each month by Premium users.
10. Write a query to find the completion rate (%) for each genre. A watch counts as completed when the viewer watched at least 90% of the movie.

## How to Participate
1. Download the three datasets
2. Create the database and the three tables in PostgreSQL, then import the CSVs
3. Clean the data and write your queries for the business questions
4. Share your solution link or screenshots with me

## Answer

```sql
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS watch_history;

-- Users table
CREATE TABLE users (
    user_id      INT PRIMARY KEY,
    user_name    VARCHAR(50),
    gender       VARCHAR(10),
    age          INT,
    city         VARCHAR(30),
    plan         VARCHAR(10),
    signup_date  DATE
);

-- Movies table
CREATE TABLE movies (
    movie_id       INT PRIMARY KEY,
    title          VARCHAR(60),
    genre          VARCHAR(20),
    release_year   INT,
    duration_mins  INT,
    language       VARCHAR(20)
);

-- Watch history table (links users to the movies they watched)
CREATE TABLE watch_history (
    watch_id         INT PRIMARY KEY,
    user_id          INT REFERENCES users(user_id),
    movie_id         INT REFERENCES movies(movie_id),
    watch_date       DATE,
    minutes_watched  INT,
    device           VARCHAR(10),
    user_rating      INT
);

COPY users
FROM '/private/tmp/users.csv'
WITH (FORMAT csv, HEADER true);

COPY movies
FROM '/private/tmp/movies.csv'
WITH (FORMAT csv, HEADER true);

COPY watch_history
FROM '/private/tmp/watch_history.csv'
WITH (FORMAT csv, HEADER true);

-- ------------------------------------------------------------
-- DATA EXPLORATION AND CLEANING
-- ------------------------------------------------------------

-- Row count of each table
SELECT 'users' AS table_name,
	COUNT(*) AS total_rows
FROM public.users
UNION ALL
SELECT 'movies',
	COUNT(*)
FROM public.movies
UNION ALL
SELECT 'watch_history',
	COUNT(*)
FROM public.watch_history;

-- Unique genres
SELECT DISTINCT genre
FROM public.movies;

-- Unique subscription plans
SELECT DISTINCT plan
FROM public.users;

-- Check for NULL values in users
SELECT *
FROM public.users
WHERE 
	user_name IS NULL OR
	gender IS NULL OR
	age IS NULL OR
	city IS NULL OR
	plan IS NULL OR
	signup_date IS NULL;

-- Check for NULL values in watch_history (user_rating is left out on purpose: not every viewer rates a movie,
--  so an empty rating is normal and should NOT be deleted)
SELECT *
FROM public.watch_history
WHERE
	user_id IS NULL OR
	movie_id IS NULL OR
	watch_date IS NULL OR
	minutes_watched IS NULL OR
	device IS NULL;

-- Users with a missing city: label them 'Unknown'
UPDATE public.users
SET city = COALESCE (city, 'Unknown')
WHERE city IS NULL;

-- Watch records with missing minutes cannot be used: delete them
DELETE
FROM public.watch_history
WHERE minutes_watched IS NULL;

-- Confirm the record count after cleaning

SELECT
	COUNT(*) AS min_watched_clean
FROM public.watch_history;


-- ------------------------------------------------------------
-- BUSINESS QUESTIONS
-- ------------------------------------------------------------

-- Write a query to find the number of times movies were watched and the total minutes watched for each genre, most watched first.
SELECT m.genre,
	COUNT(w.watch_id) AS no_of_watched,
	SUM(w.minutes_watched) AS total_mins_watched
FROM public.watch_history w
JOIN public.movies m ON m.movie_id = w.movie_id
GROUP BY m.genre
ORDER BY no_of_watched DESC;

-- Write a query to find the 10 most watched movies (show title, genre and number of times watched).
SELECT movies.title, movies.genre,
	COUNT(public.watch_history.watch_id) AS times_watched
FROM public.watch_history
JOIN public.movies ON movies.movie_id = watch_history.movie_id
GROUP BY movies.genre, movies.title
ORDER BY times_watched DESC
LIMIT 10;

-- Write a query to find the average minutes watched per session for each subscription plan.
SELECT users.plan,
	ROUND(AVG(minutes_watched),2) AS avg_mins_watched
FROM public.users
JOIN public.watch_history w ON w.user_id = users.user_id
GROUP BY users.plan
ORDER BY avg_mins_watched;

-- Write a query to find the total minutes watched in each city, highest first.
SELECT users.city,
	SUM(minutes_watched) AS total_mins_watched
FROM public.watch_history
JOIN public.users ON users.user_id = watch_history.user_id
GROUP BY users.city
ORDER BY total_mins_watched;

-- Write a query to find the average user rating for each genre, highest rated first (only count watches that have a rating).
SELECT movies.genre,
	COUNT(watch_history.user_rating) AS total_ratings,
	ROUND(AVG(watch_history.user_rating),2) AS avg_ratings
FROM public.watch_history
JOIN public.movies ON movies.movie_id = watch_history.movie_id
WHERE watch_history.user_rating IS NOT NULL
GROUP BY movies.genre
ORDER BY avg_ratings DESC;

-- Write a query to find the users who have never watched a movie.
SELECT users.user_id, users.user_name, users.plan
FROM public.users
LEFT JOIN public.watch_history ON watch_history.user_id = users.user_id
WHERE watch_history.watch_id IS NULL;

-- Write a query to find the movies that nobody has watched.
SELECT movies.movie_id, movies.title, movies.genre
FROM public.movies
LEFT JOIN public.watch_history ON watch_history.movie_id = movies.movie_id
WHERE watch_id IS NULL;

-- Write a query to find the top 5 users based on total minutes watched (show name, plan and total minutes).
SELECT users.user_name, users.plan,
	COUNT(users.user_id) AS total_users,
	SUM(minutes_watched) AS total_minutes
FROM public.users
JOIN public.watch_history ON watch_history.user_id = users.user_id
GROUP BY users.user_name, users.plan
ORDER BY total_minutes DESC
LIMIT 5;

-- Write a query to find the number of times movies were watched in each month by Premium users.
SELECT
	EXTRACT (MONTH FROM watch_history.watch_date) AS month_number,
	COUNT(*) AS total_time_number
FROM public.watch_history
JOIN public.users ON users.user_id = watch_history.user_id
WHERE users.plan = 'Premium'
GROUP BY month_number
ORDER BY total_time_number;

-- Write a query to find the completion rate (%) for each genre. A watch counts as completed when the viewer watched at least 90% of the movie.
SELECT movies.genre,
	COUNT(*) AS total_watches,
	COUNT(
		CASE
			WHEN watch_history.minutes_watched >= 0.9 * movies.duration_mins THEN 'Completed'
		END
	) * 100 / COUNT(*) AS completion_rate
FROM public.watch_history
JOIN public.movies ON movies.movie_id = watch_history.movie_id
GROUP BY movies.genre
ORDER BY completion_rate DESC;
```
## Findings

- **Popular Genres**: Drama was the most watched genre (952 sessions, 88,301 minutes), followed by Comedy (924) and Thriller (761). Documentary was the least watched with only 52 sessions.
- **Top Movies**: "The Iron Mirror" (Drama) was the most watched movie with 360 views, far ahead of "The Last Letter" in second place (191).
- **Subscription Plans**: Premium users watched the longest per session (86.7 minutes), while Free users watched the shortest (79.8 minutes).
- **Viewer Ratings**: Drama (3.89) and Animation (3.87) were the highest rated genres, while Horror had the lowest rating (3.20).
- **Completion Rate**: Horror had the highest completion rate (67.42%) and Comedy the lowest (58.66%).
- **Inactive Users and Movies**: 9 users have never watched a movie, and 4 movies have never been watched.
- **Top Viewers**: The top 5 users by minutes watched are all Premium, led by Peace Musa with 11,437 minutes.

## Reports

- **Content Performance**: Views, minutes watched, ratings and completion rate for each genre.
- **City Analysis**: Lagos led with 142,452 minutes watched, followed by Port Harcourt (86,019) and Abuja (76,606). Kano had the least (49,801).
- **Trend Analysis**: Premium viewing grew from 116 sessions in January to a peak of 255 in October.

## Conclusion

This project covered database setup with related tables, data cleaning, exploration and business analysis using joins. The findings show that Drama and Comedy drive most viewing, Premium users are the most engaged, and viewing grew strongly through the year. The platform can use these insights to promote its best genres, bring back inactive users and review movies that nobody watches.
