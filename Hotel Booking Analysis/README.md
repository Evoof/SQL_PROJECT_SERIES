# Project 07: Hotel Bookings Analysis

**Level:** Intermediate
**Database:** `p7_hotel_db`
**Solution release date:** [add date]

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

## Solution
Coming soon.
