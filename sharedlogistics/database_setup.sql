-- ======================================================
-- LogiShare Shared Logistics System Database Setup Script
-- Compatible with MySQL Workbench & MySQL Server 8.0+
-- ======================================================

CREATE DATABASE IF NOT EXISTS logishare_db;
USE logishare_db;

CREATE TABLE IF NOT EXISTS shipments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tracking_id VARCHAR(50) NOT NULL UNIQUE,
    sender_name VARCHAR(100) NOT NULL,
    receiver_name VARCHAR(100) NOT NULL,
    pickup_address TEXT NOT NULL,
    destination TEXT NOT NULL,
    weight DOUBLE DEFAULT 1.0,
    status VARCHAR(50) DEFAULT 'BOOKED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Pre-populate sample shipments for testing
INSERT INTO shipments (tracking_id, sender_name, receiver_name, pickup_address, destination, weight, status)
VALUES 
('LOGI-1001', 'Alice Smith', 'Bob Johnson', '123 Main St, Cityville', '456 Market St, Townsville', 2.5, 'IN_TRANSIT'),
('LOGI-1002', 'Charlie Brown', 'Diana Prince', '789 Oak Ave, Metrocity', '101 Pine Rd, Capital City', 4.0, 'DELIVERED'),
('LOGI-1003', 'Edward Nygma', 'Fiona Gallagher', '222 Elm St, Suburbia', '333 Maple Ave, Uptown', 1.2, 'BOOKED')
ON DUPLICATE KEY UPDATE tracking_id=tracking_id;

SELECT * FROM shipments;
