# Project 06: Movie Streaming Analysis

**Level:** Intermediate
**Database:** `p6_streaming_db`
**Solution release date:** [add date]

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

## Solution
Coming soon.
