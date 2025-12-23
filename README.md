# Vehicle Rental System – Database Design & SQL Queries

## Project Overview

This project is a simplified **Vehicle Rental System** database designed to demonstrate
understanding of **relational database design**, **ERD relationships**, and **SQL queries**.

The system manages:

- Users
- Vehicles
- Bookings

## Database Design

The database consists of three main tables:

### 1. Users

Stores user-related information.

- User roles: Admin or Customer
- Each user has a unique email address

### 2. Vehicles

Stores vehicle-related information.

- Vehicle type: car, bike, or truck
- Registration number is unique
- Availability status tracks whether a vehicle is available, rented, or under maintenance

### 3. Bookings

Stores booking information.

- Each booking is linked to one user and one vehicle
- Booking status tracks the lifecycle of a booking
- Total cost is stored for each booking

### Relationships

- One user can make multiple bookings (One-to-Many)
- Multiple bookings can be linked to one vehicle (Many-to-One)
- Each booking connects one user and one vehicle

---

## SQL Queries Explanation

All the queries are available in [queries.sql](https://github.com/rakibulhasanroki/b6a3/blob/main/queries.sql)

### Query 1: INNER JOIN

Retrieves booking information along with:

- Customer name
- Vehicle name

This query uses **INNER JOIN** to combine data from Users, Vehicles, and Bookings tables.

```
select b.booking_id as booking_id,
u.name as customer_name,
v.name as vehicle_name,
b.start_date as start_date,
b.end_date as end_date,
b.status as status  from bookings as b
inner join users as u on b.user_id = u.user_id
inner join vehicles as v on b.vehicle_id = v.vehicle_id
```

### Query 2: NOT EXISTS

Finds all vehicles that have **never been booked**.

This query uses **NOT EXISTS** to check vehicles that do not appear in the Bookings table.

```
select * from vehicles as v
where not exists (select * from bookings as b where b.vehicle_id = v.vehicle_id )
order by v.vehicle_id
```

### Query 3: WHERE Clause

Retrieves all **available vehicles of a specific type** (e.g., cars).

This query uses the **WHERE** clause to filter vehicles based on type and availability.

```
select * from vehicles
where type = 'car' and status = 'available'
```

### Query 4: GROUP BY and HAVING

Finds the **total number of bookings for each vehicle** and displays only those vehicles
that have **more than 2 bookings**.

This query uses:

- `GROUP BY` to group bookings per vehicle
- `COUNT()` to count bookings
- `HAVING` to filter grouped results

```
select v.name as vehicle_name ,count(b.booking_id) as total_bookings from vehicles as v
join bookings as b on b.vehicle_id = v.vehicle_id
group by v.name
having count(b.booking_id)>2
```

### THANK YOU

**Rakibul Hasan Roki**

- Github: [@rakibulhasanroki](https://github.com/rakibulhasanroki)
