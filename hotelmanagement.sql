CREATE DATABASE hotel_project;
USE hotel_project;
CREATE TABLE Guests (
  guest_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  phone VARCHAR(15),
  email VARCHAR(100),
  address VARCHAR(150),
  city VARCHAR(50),
  country VARCHAR(50)
);

CREATE TABLE Rooms (
  room_id INT PRIMARY KEY AUTO_INCREMENT,
  room_number VARCHAR(10),
  room_type VARCHAR(30),
  price_per_night DECIMAL(10,2),
  status ENUM('Available', 'Booked', 'Maintenance') DEFAULT 'Available'
);

CREATE TABLE Reservations (
  reservation_id INT PRIMARY KEY AUTO_INCREMENT,
  guest_id INT,
  room_id INT,
  check_in_date DATE,
  check_out_date DATE,
  total_amount DECIMAL(10,2),
  status ENUM('Confirmed', 'CheckedIn', 'CheckedOut', 'Cancelled') DEFAULT 'Confirmed',
  FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
  FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

CREATE TABLE Payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  reservation_id INT,
  payment_date DATE,
  payment_method ENUM('Cash', 'Card', 'UPI', 'Online'),
  amount_paid DECIMAL(10,2),
  FOREIGN KEY (reservation_id) REFERENCES Reservations(reservation_id)
);


INSERT INTO Guests (first_name, last_name, phone, email, city, country)
VALUES ('Rohit', 'Kumar', '9876543210', 'rohit@gmail.com', 'Patna', 'India');


INSERT INTO Rooms (room_number, room_type, price_per_night, status)
VALUES ('101', 'Deluxe', 3000.00, 'Available');

INSERT INTO Reservations (guest_id, room_id, check_in_date, check_out_date, total_amount)
VALUES (1, 1, '2025-10-25', '2025-10-28', 9000.00);

INSERT INTO Payments (reservation_id, payment_date, payment_method, amount_paid)
VALUES (1, '2025-10-24', 'Card', 9000.00);

SELECT room_number, room_type, price_per_night
FROM Rooms
WHERE status = 'Available';

SELECT SUM(amount_paid) AS total_revenue FROM Payments;


CREATE TRIGGER after_reservation_insert
AFTER INSERT ON Reservations
FOR EACH ROW
UPDATE Rooms SET status = 'Booked' WHERE room_id = NEW.room_id;





