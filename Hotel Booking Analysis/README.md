# Project 07: Hotel Bookings Analysis

**Level:** Intermediate

## Overview
You have just joined a hotel group with three branches as a data analyst. Management wants to know which branches and room types earn the most, which guests spend the most, how many bookings get cancelled, and which guests and rooms are sitting idle. This project has **three related tables**, so you will practise joining them. You will set up the database, clean the data, explore it, and answer 10 business questions using SQL. It is a friendly step up for anyone who has finished the beginner projects.

## Skills Covered
`JOIN` · `LEFT JOIN` · `UNION ALL` · `GROUP BY` · `ORDER BY` · `LIMIT` · `CASE WHEN` · `EXTRACT` · date subtraction · `COALESCE` · `UPDATE` · `DELETE`

## Dataset
Three CSV files, all in this folder:
- [`guests.csv`](./guests.csv): 300 guests
- [`rooms.csv`](./rooms.csv): 60 rooms across 3 branches
- [`bookings.csv`](./bookings.csv): 3,000 bookings made for stays during 2025

All prices are in Naira (₦).

**How the tables connect**

```
guests (guest_id)  →  bookings (guest_id, room_id)  ←  rooms (room_id)
```

Each row in `bookings` links one guest to one room.

### guests
| Column | Description |
|--------|-------------|
| guest_id | Unique ID for each guest |
| guest_name | Full name |
| gender | Male or Female |
| age | Age of the guest |
| city | City where the guest lives |
| loyalty_tier | Standard, Silver or Gold |

### rooms
| Column | Description |
|--------|-------------|
| room_id | Unique ID for each room |
| branch | Lagos, Abuja or Port Harcourt |
| room_type | Standard, Deluxe, Executive or Suite |
| floor | Floor the room is on |
| capacity | Number of guests the room can take |
| price_per_night | Price for one night in Naira |

### bookings
| Column | Description |
|--------|-------------|
| booking_id | Unique ID for each booking |
| guest_id | The guest who made the booking |
| room_id | The room that was booked |
| booking_date | Date the booking was made |
| check_in_date | Date the guest checks in |
| check_out_date | Date the guest checks out |
| booking_channel | Website, Mobile App, Travel Agent or Walk-in |
| status | Completed or Cancelled |
| guest_rating | Rating from 1 to 5 (can be empty) |

> **Note:** `guest_rating` is empty for cancelled bookings and for guests who did not rate their stay. This is normal, so do not delete those rows.

## Helpful Formulas
- **Number of nights** = `check_out_date - check_in_date`
- **Revenue of a booking** = number of nights × `price_per_night`
- Revenue should only count **Completed** bookings.

## Objectives
1. **Set up the database:** Create `p7_hotel_db` and the three tables. Link them using primary and foreign keys, then import the CSVs in the right order (guests, rooms, bookings).
2. **Data exploration:** Find the number of rows in each table, the branches, room types, booking channels and statuses.
3. **Data cleaning:** Find missing values. Label guests with a missing city as `Unknown`, and delete bookings with a missing check-out date.
4. **Business analysis:** Use joins to answer the business questions below.

## Business Questions
1. Write a query to find the number of completed bookings and the total revenue for each branch, highest revenue first.
2. Write a query to find the number of completed bookings and the total revenue for each room type.
3. Write a query to find the average length of stay (in nights) for each loyalty tier.
4. Write a query to find the cancellation rate (%) for each branch, highest first.
5. Write a query to find the top 5 guests based on the total amount spent on completed bookings.
6. Write a query to find the guests who have never made a booking.
7. Write a query to find the rooms that have never been booked.
8. Write a query to find the number of completed bookings in each month at the Lagos branch (use the check-in date).
9. Write a query to find the average guest rating for each room type, highest rated first (only count bookings that have a rating).
10. Write a query to find the number of bookings for each booking channel in each branch.

## How to Participate
1. Download the three datasets
2. Create the database and the three tables in PostgreSQL, then import the CSVs
3. Clean the data and write your queries for the business questions
4. Share your solution link or screenshots with me

## Answer

``` sql
check_out_dateDROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS guests;
DROP TABLE IF EXISTS rooms;

-- Guests table
CREATE TABLE guests (
    guest_id      INT PRIMARY KEY,
    guest_name    VARCHAR(50),
    gender        VARCHAR(10),
    age           INT,
    city          VARCHAR(30),
    loyalty_tier  VARCHAR(10)
);

-- Rooms table
CREATE TABLE rooms (
    room_id          INT PRIMARY KEY,
    branch           VARCHAR(30),
    room_type        VARCHAR(20),
    floor            INT,
    capacity         INT,
    price_per_night  NUMERIC(10,2)
);

-- Bookings table (links guests to the rooms they booked)
CREATE TABLE bookings (
    booking_id       INT PRIMARY KEY,
    guest_id         INT REFERENCES guests(guest_id),
    room_id          INT REFERENCES rooms(room_id),
    booking_date     DATE,
    check_in_date    DATE,
    check_out_date   DATE,
    booking_channel  VARCHAR(20),
    status           VARCHAR(15),
    guest_rating     INT
);

-- Load the CSVs in this order (change the paths to where your files are saved)
COPY guests
FROM '/private/tmp/guests.csv'
WITH (FORMAT csv, HEADER true);

COPY rooms
FROM '/private/tmp/rooms.csv'
WITH (FORMAT csv, HEADER true);

COPY bookings
FROM '/private/tmp/bookings.csv'
WITH (FORMAT csv, HEADER true);


-- ------------------------------------------------------------
-- 2. DATA EXPLORATION AND CLEANING
-- ------------------------------------------------------------

-- Row count of each table
SELECT 'guests' AS table_name,
	COUNT(*) AS total_rows
FROM guests
UNION ALL
SELECT 'rooms',
	COUNT(*)
FROM rooms
UNION ALL
SELECT 'bookings',
	COUNT(*)
FROM bookings;\

-- Unique branches and room types
SELECT DISTINCT branch
FROM rooms;

SELECT DISTINCT room_type
FROM rooms;

-- Unique booking channels and statuses
SELECT DISTINCT booking_channel
FROM bookings;

SELECT DISTINCT status
FROM bookings;

-- Check for NULL values in guests
SELECT *
FROM guests 
WHERE
	guest_name IS NULL OR
	gender IS NULL OR
	age IS NULL OR
	city IS NULL OR
	loyalty_tier IS NULL;

-- Guests with a missing city: label them 'Unknown'
UPDATE guests
SET city = COALESCE(city, 'Unknown')
WHERE city IS NULL;

-- Check for NULL values in bookings
-- (guest_rating is left out on purpose: cancelled bookings and guests who did not rate have no rating, so an empty rating is normal and should NOT be deleted)

SELECT *
FROM bookings
WHERE
	guest_id IS NULL OR
	room_id IS NULL OR
	booking_date IS NULL OR
	check_in_date IS NULL OR
	check_out_date IS NULL OR
	booking_channel IS NULL;

DELETE
FROM bookings
WHERE check_out_date IS NULL;

SELECT
	COUNT(*) AS booking_cleaning
FROM bookings;

-- ------------------------------------------------------------
-- 3. BUSINESS QUESTIONS
-- Revenue = number of nights x price per night
-- Number of nights = check_out_date - check_in_date
-- ------------------------------------------------------------

-- Write a query to find the number of completed bookings and the total revenue for each branch, highest revenue first.
SELECT rooms.branch,
	COUNT(bookings.booking_id) AS completed_bookings,
	SUM((check_out_date - check_in_date) * price_per_night) AS revenue
FROM bookings
JOIN public.rooms ON rooms.room_id = bookings.room_id
WHERE status = 'Completed'
GROUP BY rooms.branch
ORDER BY revenue DESC;

-- Write a query to find the number of completed bookings and the total revenue for each room type.
SELECT room_type,
	COUNT(bookings.booking_id) AS completed_bookings,
	SUM((check_out_date - check_in_date) * price_per_night) AS revenue
FROM public.bookings
JOIN rooms ON rooms.room_id = bookings.room_id
WHERE status = 'Completed'
GROUP BY room_type
ORDER BY revenue DESC;

-- Write a query to find the average length of stay (in nights) for each loyalty tier.
SELECT guests.loyalty_tier,
	ROUND(AVG(bookings.check_out_date - bookings.check_in_date),2) AS avg_length_of_stay
FROM public.bookings
JOIN guests ON guests.guest_id = bookings.guest_id
WHERE bookings.status = 'Completed'
GROUP BY guests.loyalty_tier
ORDER BY avg_length_of_stay DESC;

-- Write a query to find the cancellation rate (%) for each branch, highest first. 
SELECT rooms.branch,
	COUNT(*) AS total_bookings,
	COUNT(
		CASE
			WHEN bookings.status = 'Cancelled' THEN 1
		END
	) AS cancelled_bookings,
	100 * COUNT(
		CASE
			WHEN bookings.status = 'Cancelled' THEN 1 
		END
	) / COUNT(*) AS cancellation_rate
FROM public.bookings
JOIN public.rooms ON rooms.room_id = bookings.room_id
GROUP BY rooms.branch
ORDER BY cancellation_rate DESC;

-- Write a query to find the top 5 guests based on the total amount spent on completed bookings.
SELECT guests.guest_id, guests.guest_name,
	COUNT(guests.guest_id) AS total_guests,
	SUM((check_out_date - check_in_date) * rooms.price_per_night) AS total_amt_spent
FROM public.guests
JOIN public.bookings ON bookings.guest_id = guests.guest_id
JOIN public.rooms ON rooms.room_id = bookings.room_id
WHERE status = 'Completed'
GROUP BY guests.guest_id, guests.guest_name
ORDER BY total_amt_spent DESC
LIMIT 5;

-- Write a query to find the guests who have never made a booking.
SELECT guests.guest_id, guests.guest_name
FROM public.guests
LEFT JOIN public.bookings ON bookings.guest_id = guests.guest_id
WHERE bookings.booking_id IS NULL
GROUP BY guests.guest_id;

-- Write a query to find the rooms that have never been booked.
SELECT rooms.room_id, rooms.room_type
FROM public.rooms
LEFT JOIN public.bookings ON bookings.room_id = rooms.room_id
WHERE bookings.booking_id IS NULL
GROUP BY rooms.room_id, rooms.room_type;

-- Write a query to find the number of completed bookings in each month at the Lagos branch (use the check-in date).
SELECT booking_id,
	COUNT(booking_id) AS total_bookings,
	EXTRACT(MONTH FROM bookings.check_in_date) AS month_number
FROM public.bookings
JOIN public.rooms ON bookings.room_id = rooms.room_id
WHERE branch = 'Lagos' AND status = 'Completed'
GROUP BY booking_id
ORDER BY month_number DESC;

-- Write a query to find the average guest rating for each room type, highest rated first (only count bookings that have a rating).
SELECT rooms.room_type,
	COUNT(bookings.guest_rating) AS total_rating,
	ROUND(AVG(bookings.guest_rating),2) AS avg_rating
FROM public.bookings
JOIN public.rooms ON rooms.room_id = bookings.room_id
WHERE bookings.guest_rating IS NOT NULL
GROUP BY rooms.room_type
ORDER BY avg_rating DESC;

-- Write a query to find the number of bookings for each booking channel in each branch.
SELECT bookings.booking_channel, rooms.branch,
	COUNT(*) AS total_booking
FROM public.bookings
JOIN public.rooms ON rooms.room_id = bookings.room_id
GROUP BY bookings.booking_channel, rooms.branch
ORDER BY rooms.branch, total_booking DESC;
	
```

## Findings

- **Branch Revenue**: Lagos earned the most (₦86.4M), followed by Abuja (₦78.8M) and Port Harcourt (₦57.4M). Abuja had the most completed bookings (1,003), but Lagos rooms cost more per night.
- **Room Types**: Standard rooms brought in the most revenue (₦100.8M from 1,634 bookings), followed by Deluxe (₦85.0M). Suites earned more than Executive rooms (₦18.9M vs ₦17.9M) with far fewer bookings (77 vs 122).
- **Length of Stay**: Guests stayed about 2 nights on average across all loyalty tiers (Standard 2.21, Gold 2.16, Silver 2.14).
- **Cancellations**: Cancellation rates were close, with Port Harcourt highest (10.42%) and Lagos lowest (9.10%).
- **Top Guest**: Chidi Nnamdi (Gold) spent ₦9.35M, over three times more than the next guest (₦2.83M).
- **Idle Guests and Rooms**: 15 guests have never made a booking, and 5 rooms have never been booked.
- **Guest Ratings**: Suites were rated highest (4.28) and Standard rooms lowest (3.50).
- **Booking Channels**: The Website was the top channel in every branch, and Walk-in was the lowest.

## Reports

- **Revenue Summary**: Total revenue of about ₦222.6M from completed bookings, split by branch and room type.
- **Trend Analysis**: Lagos bookings peaked in December (107) and were lowest in June (56).
- **Guest Insights**: Top spenders, guests with no bookings and ratings by room type.

## Conclusion

This project covered database setup with related tables, data cleaning, exploration and business analysis using joins. The findings show that Lagos earns the most per booking, Standard and Deluxe rooms drive most of the revenue, and the Website is the strongest booking channel. The hotel can use these insights to fill idle rooms, promote Suites and plan for the December rush.
