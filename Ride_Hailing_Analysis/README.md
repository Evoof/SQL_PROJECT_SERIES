# Project 08: Ride-Hailing Trips Analysis

**Level:** Intermediate
**Database:** `p8_ridehailing_db`
**Solution release date:** [add date]

## Overview
You have just joined a ride-hailing startup as a data analyst. The operations team wants to know which cities and vehicle types earn the most, how many trips get cancelled, which drivers earn the most, and which drivers and riders are inactive. This project has **three related tables**, so you will practise joining them. You will set up the database, clean the data, explore it, and answer 10 business questions using SQL. It is a friendly step up for anyone who has finished the beginner projects.

## Skills Covered
`JOIN` · `LEFT JOIN` · `UNION ALL` · `GROUP BY` · `ORDER BY` · `LIMIT` · `CASE WHEN` · `EXTRACT` · `COALESCE` · `UPDATE` · `DELETE`

## Dataset
Three CSV files, all in this folder:
- [`drivers.csv`](./drivers.csv): 80 drivers
- [`riders.csv`](./riders.csv): 300 riders
- [`trips.csv`](./trips.csv): 4,000 trips during 2025

All fares are in Naira (₦).

**How the tables connect**

```
riders (rider_id)  →  trips (rider_id, driver_id)  ←  drivers (driver_id)
```

Each row in `trips` links one rider to one driver.

### drivers
| Column | Description |
|--------|-------------|
| driver_id | Unique ID for each driver |
| driver_name | Full name |
| city | City where the driver works |
| vehicle_type | Bike, Economy, Comfort or XL |
| join_date | Date the driver joined the platform |
| driver_rating | Overall rating of the driver (out of 5) |

### riders
| Column | Description |
|--------|-------------|
| rider_id | Unique ID for each rider |
| rider_name | Full name |
| gender | Male or Female |
| city | City where the rider lives |
| signup_date | Date the rider signed up |

### trips
| Column | Description |
|--------|-------------|
| trip_id | Unique ID for each trip |
| rider_id | The rider who requested the trip |
| driver_id | The driver assigned to the trip |
| trip_date | Date of the trip |
| distance_km | Distance of the trip in kilometres |
| duration_mins | Duration of the trip in minutes |
| fare | Fare charged in Naira |
| payment_method | Card, Cash, Wallet or Transfer |
| status | Completed or Cancelled |
| rider_rating | Rating from 1 to 5 (can be empty) |

> **Notes:**
> - Cancelled trips have no distance, duration or fare (they show as 0), so use `status = 'Completed'` for questions about fares.
> - `rider_rating` is empty for cancelled trips and for riders who did not rate the trip. This is normal, so do not delete those rows.

## Objectives
1. **Set up the database:** Create `p8_ridehailing_db` and the three tables. Link them using primary and foreign keys, then import the CSVs in the right order (drivers, riders, trips).
2. **Data exploration:** Find the number of rows in each table, the cities, vehicle types, payment methods and trip statuses.
3. **Data cleaning:** Find missing values. Label riders with a missing city as `Unknown`, and delete trips with a missing fare.
4. **Business analysis:** Use joins to answer the business questions below.

## Business Questions
1. Write a query to find the number of completed trips and the total fare for each city (use the driver's city), highest fare first.
2. Write a query to find the number of completed trips, the average fare and the average distance for each vehicle type.
3. Write a query to find the average rider rating for each vehicle type (only count trips that have a rating).
4. Write a query to find the cancellation rate (%) for each city (use the driver's city), highest first.
5. Write a query to find the top 5 drivers based on total earnings from completed trips.
6. Write a query to find the drivers who have never been given a trip.
7. Write a query to find the riders who have never taken a trip.
8. Write a query to find the number of completed trips in each month for Lagos drivers.
9. Write a query to find the number of completed trips and the total amount spent by each gender of rider.
10. Write a query to find the number of completed trips for each vehicle type and payment method.

## How to Participate
1. Download the three datasets
2. Create the database and the three tables in PostgreSQL, then import the CSVs
3. Clean the data and write your queries for the business questions
4. Share your solution link or screenshots with me

## Solution
Coming soon.
