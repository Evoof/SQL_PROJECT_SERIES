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