-- Real Estate Management System Database Schema

-- Create database
CREATE DATABASE IF NOT EXISTS real_estate_db;
USE real_estate_db;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'property_manager', 'tenant') NOT NULL,
    mobile VARCHAR(20),
    address TEXT,
    photo VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Properties table
CREATE TABLE properties (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    type ENUM('apartment', 'house', 'villa', 'commercial') NOT NULL,
    bedrooms INT NOT NULL,
    bathrooms INT NOT NULL,
    area VARCHAR(50) NOT NULL,
    furnished BOOLEAN DEFAULT FALSE,
    approved BOOLEAN DEFAULT FALSE,
    images JSON,
    manager_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (manager_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Inquiries table
CREATE TABLE inquiries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    tenant_id INT NOT NULL,
    message TEXT NOT NULL,
    status ENUM('pending', 'responded', 'closed') DEFAULT 'pending',
    response TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE CASCADE,
    FOREIGN KEY (tenant_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Bookings table
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    tenant_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status ENUM('requested', 'approved', 'rejected', 'completed') DEFAULT 'requested',
    total_price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(id) ON DELETE CASCADE,
    FOREIGN KEY (tenant_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Notifications table
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    type ENUM('info', 'warning', 'success', 'error') DEFAULT 'info',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Transactions table
CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    status ENUM('pending', 'completed', 'failed', 'refunded') DEFAULT 'pending',
    transaction_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE
);

-- Insert default admin user (password: admin123)
INSERT INTO users (name, email, password, role) VALUES 
('Admin User', 'admin@example.com', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'admin');

-- Sample property managers
INSERT INTO users (name, email, password, role, mobile, address) VALUES 
('John Property Manager', 'john@example.com', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'property_manager', '+1234567890', '123 Main St, City'),
('Jane Property Manager', 'jane@example.com', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'property_manager', '+1234567891', '456 Oak Ave, Town');

-- Sample tenants
INSERT INTO users (name, email, password, role, mobile, address) VALUES 
('Alice Tenant', 'alice@example.com', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'tenant', '+1234567892', '789 Elm St, Village'),
('Bob Tenant', 'bob@example.com', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'tenant', '+1234567893', '101 Pine Rd, Borough');

-- Sample properties
INSERT INTO properties (title, description, location, price, type, bedrooms, bathrooms, area, furnished, approved, manager_id) VALUES 
('Beautiful Downtown Apartment', 'Modern apartment in the heart of downtown with great views.', 'Downtown', 1500.00, 'apartment', 2, 2, '1200 sq ft', TRUE, TRUE, 2),
('Spacious Suburban House', 'Large family home in a quiet neighborhood with garden.', 'Suburbia', 2500.00, 'house', 4, 3, '2500 sq ft', TRUE, TRUE, 3),
('Luxury Waterfront Villa', 'Stunning villa with private beach access and infinity pool.', 'Waterfront', 5000.00, 'villa', 5, 5, '4500 sq ft', TRUE, TRUE, 2);

-- Sample inquiries
INSERT INTO inquiries (property_id, tenant_id, message) VALUES 
(1, 4, 'Hi, I am interested in this apartment. Is it still available?'),
(2, 5, 'Could you provide more details about the garden?');

-- Sample bookings
INSERT INTO bookings (property_id, tenant_id, start_date, end_date, total_price) VALUES 
(1, 4, '2025-12-01', '2026-11-30', 18000.00),
(3, 5, '2025-12-15', '2026-12-14', 60000.00);

-- Sample notifications
INSERT INTO notifications (user_id, title, message, type) VALUES 
(2, 'New Inquiry', 'You have received a new inquiry for your property.', 'info'),
(4, 'Booking Approved', 'Your booking request has been approved.', 'success');

-- Sample transactions
INSERT INTO transactions (booking_id, amount, payment_method, status, transaction_id) VALUES 
(1, 18000.00, 'Credit Card', 'completed', 'txn_1234567890'),
(2, 60000.00, 'Bank Transfer', 'pending', 'txn_0987654321');