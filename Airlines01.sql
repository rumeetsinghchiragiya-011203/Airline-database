-- ==============================
-- Create Database & Select It
-- ==============================
CREATE DATABASE IF NOT EXISTS airline_system;
USE airline_system;

-- ==============================
-- 1. Aircraft Table
-- ==============================
CREATE TABLE IF NOT EXISTS aircraft (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    status ENUM('Active', 'Maintenance') DEFAULT 'Active'
);

-- ==============================
-- 2. Flights Table
-- ==============================
CREATE TABLE IF NOT EXISTS flights (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(20) UNIQUE NOT NULL,
    source VARCHAR(50) NOT NULL,
    destination VARCHAR(50) NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    aircraft_id INT,
    status ENUM('Scheduled', 'Delayed', 'Cancelled', 'Completed') DEFAULT 'Scheduled',
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(aircraft_id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX (flight_number),
    INDEX (source),
    INDEX (destination)
);

-- ==============================
-- 3. Crew Table
-- ==============================
CREATE TABLE IF NOT EXISTS crew (
    crew_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role ENUM('Pilot', 'Co-Pilot', 'Attendant', 'Ground Staff') NOT NULL,
    availability BOOLEAN DEFAULT TRUE
);

-- ==============================
-- 4. Flight_Crew (Mapping Table)
-- ==============================
CREATE TABLE IF NOT EXISTS flight_crew (
    flight_id INT,
    crew_id INT,
    PRIMARY KEY (flight_id, crew_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (crew_id) REFERENCES crew(crew_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ==============================
-- 5. Passengers Table
-- ==============================
CREATE TABLE IF NOT EXISTS passengers (
    passenger_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) DEFAULT NULL,
    passport_number VARCHAR(20) UNIQUE
);

-- ==============================
-- 6. Bookings Table
-- ==============================
CREATE TABLE IF NOT EXISTS bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    passenger_id INT NOT NULL,
    seat_number VARCHAR(5) NOT NULL,
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Booked', 'Cancelled', 'Checked-In', 'Completed') DEFAULT 'Booked',
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    UNIQUE (flight_id, seat_number),
    INDEX (flight_id),
    INDEX (passenger_id)
);

-- ==============================
-- 7. Tickets Table
-- ==============================
CREATE TABLE IF NOT EXISTS tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    fare DECIMAL(10,2) NOT NULL CHECK (fare >= 0),
    payment_status ENUM('Pending', 'Paid', 'Failed') DEFAULT 'Pending',
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    INDEX (booking_id)
);

-- ==============================
-- 8. Maintenance Logs
-- ==============================
CREATE TABLE IF NOT EXISTS maintenance_logs (
    maintenance_id INT AUTO_INCREMENT PRIMARY KEY,
    aircraft_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    details TEXT,
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(aircraft_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    INDEX (aircraft_id)
);
SELECT * FROM airline_system