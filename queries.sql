-- Users table creation

create table users(
  user_id int primary key,
  name varchar(150) not null,
  email varchar(200) unique not null,
  password text not null ,
  phone varchar(15),
  role varchar(20) check (role in ('Admin', 'Customer')) not null
);

-- Insert data into users table

insert into users (user_id,name, email, password, phone, role)
values
(1,'Alice', 'alice@example.com', 'temp_pass11', '1234567890', 'Customer'),
(2,'Bob', 'bob@example.com', 'temp_pass22', '0987654321', 'Admin'),
(3,'Charlie', 'charlie@example.com', 'temp_pass33', '1122334455', 'Customer');

-- Vehicles table creation

create table vehicles (
  vehicle_id int primary key,
  name varchar(150) not null,
  type varchar(20) check (type in ('car', 'bike', 'truck')) not null,
  model varchar(10),
  registration_number varchar(15) unique,
  rental_price decimal(10,2),
  status varchar(20) check (status in('available','rented','maintenance')) not null
);

-- Insert data into vehicles table

insert into vehicles (vehicle_id,name, type, model, registration_number, rental_price, status)
values
(1,'Toyota Corolla', 'car', '2022', 'ABC-124', 50, 'available'),
(2,'Honda Civic', 'car', '2021', 'DEF-456', 60, 'rented'),
(3,'Yamaha R15', 'bike', '2023', 'GHI-789', 30, 'available'),
(4,'Ford F-150', 'truck', '2020', 'JKL-012', 100, 'maintenance');

-- Bookings table creation

create table bookings (
  booking_id int primary key,
  user_id int references users(user_id) on delete cascade,
  vehicle_id int references vehicles(vehicle_id) on delete cascade,
  start_date date not null,
  end_date date not null,
  status varchar(20) check (status in ('pending','confirmed','completed','cancelled')) not null,
  total_cost decimal(10,2)  
);

-- Insert data into bookings table

insert into bookings (booking_id, user_id, vehicle_id, start_date, end_date, status,total_cost)
values
(1,1, 2, '2023-10-01', '2023-10-05', 'completed',300),
(2,1, 2, '2023-11-01', '2023-11-03', 'completed',180),
(3,3, 2, '2023-12-01', '2023-12-02', 'confirmed',120),
(4,1, 1, '2023-12-10', '2023-12-12', 'pending',150);


-- Solution

-- Query 1: JOIN

select b.booking_id as booking_id,
u.name as customer_name, 
v.name as vehicle_name,
b.start_date as start_date, 
b.end_date as end_date,
b.status as status  from bookings as b 
inner join users as u on b.user_id = u.user_id
inner join vehicles as v on b.vehicle_id = v.vehicle_id;


--Query 2: EXISTS

select * from vehicles as v 
where not exists (select * from bookings as b where b.vehicle_id = v.vehicle_id ) 
order by v.vehicle_id;

-- Query 3: WHERE

select * from vehicles 
where type = 'car' and status = 'available';


-- Query 4: GROUP BY and HAVING

select v.name as vehicle_name ,count(b.booking_id) as total_bookings from vehicles as v
join bookings as b on b.vehicle_id = v.vehicle_id
group by v.name
having count(b.booking_id)>2;