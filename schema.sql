-- Hotel Room Reservation and Housekeeping System
-- Designed MySQL schema for the target Spring Boot back end.
-- Status: design only - not executed or verified for this report.
CREATE DATABASE IF NOT EXISTS hotel_reservation_db;
USE hotel_reservation_db;

CREATE TABLE guests (
  id VARCHAR(20) PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(20),
  city VARCHAR(80),
  id_proof_type VARCHAR(50),
  id_proof_number VARCHAR(50)
);

CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('GUEST','FRONT_DESK','HOUSEKEEPING','ADMIN') NOT NULL,
  guest_id VARCHAR(20) NULL,
  CONSTRAINT fk_users_guest FOREIGN KEY (guest_id)
    REFERENCES guests(id) ON DELETE SET NULL
);

CREATE TABLE room_types (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL UNIQUE,
  capacity INT NOT NULL CHECK (capacity > 0),
  amenities VARCHAR(255),
  price_per_night DECIMAL(10,2) NOT NULL CHECK (price_per_night >= 0)
);

CREATE TABLE rooms (
  id INT PRIMARY KEY AUTO_INCREMENT,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  room_type_id INT NOT NULL,
  floor INT NOT NULL,
  status ENUM('AVAILABLE','OCCUPIED','CLEANING','MAINTENANCE')
    NOT NULL DEFAULT 'AVAILABLE',
  CONSTRAINT fk_rooms_type FOREIGN KEY (room_type_id)
    REFERENCES room_types(id)
);

CREATE TABLE reservations (
  id INT PRIMARY KEY AUTO_INCREMENT,
  guest_id VARCHAR(20) NOT NULL,
  room_id INT NOT NULL,
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  guests_count INT NOT NULL CHECK (guests_count > 0),
  status ENUM('CONFIRMED','CHECKED_IN','CHECKED_OUT','CANCELLED')
    NOT NULL DEFAULT 'CONFIRMED',
  total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
  CONSTRAINT chk_reservation_dates CHECK (check_out > check_in),
  CONSTRAINT fk_res_guest FOREIGN KEY (guest_id) REFERENCES guests(id),
  CONSTRAINT fk_res_room FOREIGN KEY (room_id) REFERENCES rooms(id),
  INDEX idx_res_room_dates (room_id, check_in, check_out),
  INDEX idx_res_guest (guest_id)
);

CREATE TABLE housekeeping_tasks (
  id INT PRIMARY KEY AUTO_INCREMENT,
  room_id INT NOT NULL,
  task VARCHAR(150) NOT NULL,
  assigned_team VARCHAR(80),
  status ENUM('PENDING','IN_PROGRESS','DONE')
    NOT NULL DEFAULT 'PENDING',
  CONSTRAINT fk_hk_room FOREIGN KEY (room_id) REFERENCES rooms(id),
  INDEX idx_hk_status (status)
);
