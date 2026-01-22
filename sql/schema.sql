-- Example MySQL schema for Car & Bike Rental System
CREATE DATABASE IF NOT EXISTS rentaldb;
USE rentaldb;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(150) UNIQUE,
  password VARCHAR(255),
  role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE vehicles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150),
  type VARCHAR(20), -- 'car' or 'bike'
  model VARCHAR(100),
  price_per_day DECIMAL(10,2),
  status VARCHAR(20) DEFAULT 'available' -- available/booked/maintenance
);

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  vehicle_id INT,
  start_date DATE,
  end_date DATE,
  status VARCHAR(20) DEFAULT 'pending',
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
);
