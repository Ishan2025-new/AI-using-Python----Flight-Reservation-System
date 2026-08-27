CREATE DATABASE flightdb;
USE flightdb;
CREATE TABLE flights
(
flight_id INT PRIMARY KEY AUTO_INCREMENT,
flight_no VARCHAR(20) NOT NULL UNIQUE,
source VARCHAR(50) NOT NULL,
destination VARCHAR(50) NOT NULL,
travel_date DATE NOT NULL,
departure_time VARCHAR(20) NOT NULL,
arrival_time VARCHAR(20) NOT NULL,
price DECIMAL(10,2) NOT NULL,
seats INT NOT NULL
);
5. Create Passenger Table
CREATE TABLE passengers
(
passenger_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
phone VARCHAR(20) NOT NULL
);
6. Create Reservation Table
This table connects passengers with flights.
CREATE TABLE reservations
(
reservation_id INT PRIMARY KEY AUTO_INCREMENT,
passenger_id INT NOT NULL,
flight_id INT NOT NULL,
seat_no VARCHAR(10) NOT NULL,
booking_date DATE NOT NULL,
FOREIGN KEY (passenger_id)
REFERENCES passengers(passenger_id),
FOREIGN KEY (flight_id)
REFERENCES flights(flight_id)
);

INSERT INTO flights
(
flight_no,
source,
destination,
travel_date,
departure_time,
arrival_time,
price,
seats
)
VALUES
(
'AI101',
'Kolkata',
'Delhi',
'2026-09-10',
'08:00',
'10:30',
5500,
50
);
INSERT INTO flights
(
flight_no,
source,
destination,
travel_date,
departure_time,
arrival_time,
price,
seats
)
VALUES
(
'AI202',
'Kolkata',
'Mumbai',
'2026-09-11',
'09:30',
'12:30',
6500,
40
);
INSERT INTO flights
(
flight_no,
source,
destination,
travel_date,
departure_time,
arrival_time,
price,
seats
)
VALUES
(
'6E303',
'Delhi',
'Bangalore',
'2026-09-12',
'07:00',
'09:45',
4800,
60
);
INSERT INTO flights
(
flight_no,
source,
destination,
travel_date,
departure_time,
arrival_time,
price,
seats
)
VALUES
(
'UK404',
'Mumbai',
'Delhi',
'2026-09-15',
'14:00',
'16:15',
5200,
45
);