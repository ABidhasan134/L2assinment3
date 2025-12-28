-- database create
create database Vehicle_Rental_System
-- user create table

create table if not exists Users(
  user_id serial primary key,
  name varchar(50) not null,
  email varchar(100) not null unique,
  phone int not null,
  role varchar(20) not null default 'user' check(role in ('admin','user'))
)

-- Vehicles create table

create table if not exists Vehicles(
  vehicle_id serial primary key,
  name varchar(50) not null,
  type varchar(20) not null check(type in('car','bike','truck')),
  model date not null,
  registration_number varchar(50) not null unique,
  rental_price int not null,
  status varchar(50) not null check(status in ('available','rented','maintenance'))
)
-- create booking table
create table if not exists Bookings(
  booking_id serial primary key,
  user_id int not null,
  vehicle_id int not null,
  start_date date not null,
  end_date date not null,
  status varchar(20) not null default 'pending'
  check(status in ('pending','confirmed','completed','cancelled')),
  foreign key (user_id) references Users(user_id),
  foreign key (vehicle_id) references vehicles(vehicle_id)
)

-- insert info in table

insert into users(name,email,phone,role) 
  values ('Abid Hasan', 'abid@gmail.com', '01712345678', 'admin'),
('Rahim Uddin', 'rahim@gmail.com', '01898765432', 'user'),
('Karim Ahmed', 'karim@gmail.com', '01911223344', 'user'),
('Nusrat Jahan', 'nusrat@gmail.com', '01655667788', 'user');

-- insert into vahicle
insert into Vehicles
(name, type, model, registration_number, rental_price, status)
values('Toyota Corolla', 'car', '2022-01-01', 'DHA-1234', 3500, 'available'),
('Honda Civic', 'car', '2021-01-01', 'DHA-5678', 4000, 'rented'),
('Yamaha R15', 'bike', '2023-01-01', 'CTG-1122', 1200, 'available'),
('Isuzu Truck', 'truck', '2020-01-01', 'KHL-9988', 8000, 'maintenance');

-- insert into booking 
insert into Bookings
(user_id, vehicle_id, start_date, end_date, status)
values(1, 1, '2025-01-05', '2025-01-08', 'confirmed'),
(2, 2, '2025-01-10', '2025-01-12', 'pending'),
(3, 3, '2025-01-15', '2025-01-18', 'completed'),
(1, 2, '2025-02-01', '2025-02-03', 'cancelled');




-- Query 1
select
  b.booking_id,
  u.name as customer_name,
  v.name as vehicle_name,
  b.start_date,
  b.end_date,
  b.status
from bookings b
join users u
  on b.user_id = u.user_id
join vehicles v
  on b.vehicle_id = v.vehicle_id
order by b.booking_id;
-- Query 2
select
  v.vehicle_id,
  v.name,
  v.type,
  v.model,
  v.registration_number,
  v.rental_price,
  v.status
from vehicles v
where not exists (
  select 1
  from bookings b
  where b.vehicle_id = v.vehicle_id
)
order by v.vehicle_id;

-- Query 3
select
  vehicle_id,
  name,
  type,
  model,
  registration_number,
  rental_price,
  status
from vehicles
where type = 'car'
  and status = 'available';

-- Query 4
SELECT
  v.name AS vehicle_name,
  COUNT(b.booking_id) AS total_bookings
FROM bookings b
JOIN vehicles v
  ON b.vehicle_id = v.vehicle_id
GROUP BY v.name
HAVING COUNT(b.booking_id) > 2;






