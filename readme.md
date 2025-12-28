            Vehicle Booking Management System (SQL)

Project Overview

This project is a Vehicle Booking Management System built using SQL (PostgreSQL).
It manages users, vehicles, and bookings, allowing efficient tracking of vehicle availability, customer bookings, and rental status.

The database demonstrates practical usage of:

Table creation with constraints

Foreign key relationships

Data insertion

SQL queries using SELECT, WHERE, JOIN, GROUP BY, HAVING, and COUNT

Entity Relationship (ER) Diagram
ER Diagram Overview

The database consists of three main entities:
Users
Vehicles
Bookings

The relationships are designed to reflect a real-world vehicle rental system.

Entities & Attributes
Users

user_id (PK)
name
email
phone
role

Vehicles
vehicle_id (PK)
name
type
model
registration_number
rental_price
status

Bookings
booking_id (PK)
user_id (FK)
vehicle_id (FK)
start_date
end_date
status

Relationships

Users → Bookings
One user can make many bookings
Relationship: One-to-Many (1:N)

Vehicles → Bookings
One vehicle can be booked many times
Relationship: One-to-Many (1:N)

Bookings
Acts as a junction entity connecting Users and Vehicles

Technologies Used
PostgreSQL
SQL (DDL & DML)

Learning Outcomes

Database normalization
Relationship handling using foreign keys
Filtering and aggregation using SQL
Writing real-world rental system queries

Author
Raisul Islam
