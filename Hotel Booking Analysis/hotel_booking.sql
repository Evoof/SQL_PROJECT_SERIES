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
	





