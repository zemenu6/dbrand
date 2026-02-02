/**
 * DBRAND SHOES E-COMMERCE DATABASE SCHEMA
 * 
 * Purpose: Complete database structure for three-tier e-commerce system
 * 
 * Architecture:
 * - PostgreSQL database with UUID primary keys
 * - Normalized design for data integrity
 * - Optimized indexes for performance
 * - Triggers for automatic data management
 * - Views for complex queries
 * 
 * Key Features:
 * - User management with role-based access
 * - Product catalog with inventory tracking
 * - Order processing with delivery management
 * - Payment tracking and reconciliation
 * - Audit trails with timestamps
 * 
 * Advantages:
 * - Scalable design for growth
 * - Data integrity with foreign keys
 * - Performance optimization with indexes
 * - Automatic data management with triggers
 * - Flexible querying with views
 */

-- Enhanced Database Schema for Three-Tier Architecture
-- Dbrand Shoes E-Commerce System

-- Create database
CREATE DATABASE IF NOT EXISTS dbrand_db;

-- Use the database
\c dbrand_db;

-- Create UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

/**
 * USERS TABLE - User Account Management
 * 
 * Purpose: Stores user accounts with authentication and authorization data
 * 
 * Key Features:
 * - UUID primary keys for security
 * - Role-based access control (USER/ADMIN)
 * - Soft delete capability with is_deleted flag
 * - Account status management with is_enabled
 * - Audit trail with timestamps
 * 
 * Advantages:
 * - Secure user identification
 * - Flexible role management
 * - Account lifecycle tracking
 * - Data retention for compliance
 */
-- Users table with enhanced fields for admin management
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER' CHECK (role IN ('USER', 'ADMIN')),
    is_enabled BOOLEAN NOT NULL DEFAULT true,
    is_deleted BOOLEAN NOT NULL DEFAULT false,
    last_login TIMESTAMP,
    password_changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Shoes table with enhanced fields
CREATE TABLE shoes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(200) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    is_deleted BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Shoe images table (separate from shoes for better management)
CREATE TABLE shoe_images (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    shoe_id UUID NOT NULL REFERENCES shoes(id) ON DELETE CASCADE,
    image_url VARCHAR(500) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT false,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Shoe sizes table with enhanced stock management
CREATE TABLE shoe_sizes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    shoe_id UUID NOT NULL REFERENCES shoes(id) ON DELETE CASCADE,
    size INTEGER NOT NULL,
    stock_count INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(shoe_id, size)
);

-- Orders table with enhanced tracking
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id),
    order_number VARCHAR(50) UNIQUE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PROCESSING' CHECK (status IN ('PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delivery_date TIMESTAMP,
    delivery_days INTEGER DEFAULT 7,
    tracking_number VARCHAR(100),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order items table with enhanced details
CREATE TABLE order_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    shoe_id UUID NOT NULL REFERENCES shoes(id),
    shoe_name VARCHAR(200) NOT NULL,
    shoe_brand VARCHAR(100) NOT NULL,
    size INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Payments table with enhanced tracking
CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    payment_reference VARCHAR(100) UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PAID', 'FAILED', 'REFUNDED')),
    amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(50),
    payment_date TIMESTAMP,
    gateway_response TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_enabled ON users(is_enabled);
CREATE INDEX idx_shoes_brand ON shoes(brand);
CREATE INDEX idx_shoes_active ON shoes(is_active);
CREATE INDEX idx_shoe_images_shoe_id ON shoe_images(shoe_id);
CREATE INDEX idx_shoe_images_primary ON shoe_images(is_primary);
CREATE INDEX idx_shoe_sizes_shoe_id ON shoe_sizes(shoe_id);
CREATE INDEX idx_shoe_sizes_active ON shoe_sizes(is_active);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_shoe_id ON order_items(shoe_id);
CREATE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_payments_status ON payments(status);

-- Create function to generate order numbers
CREATE OR REPLACE FUNCTION generate_order_number()
RETURNS TRIGGER AS $$
BEGIN
    NEW.order_number = 'ORD' || to_char(NEW.created_at, 'YYYYMMDD') || LPAD(EXTRACT(MICROSECONDS FROM NEW.created_at)::text, 6, '0');
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger for order number generation
CREATE TRIGGER generate_order_number_trigger
    BEFORE INSERT ON orders
    FOR EACH ROW
    EXECUTE FUNCTION generate_order_number();

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_shoes_updated_at BEFORE UPDATE ON shoes FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_shoe_sizes_updated_at BEFORE UPDATE ON shoe_sizes FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_payments_updated_at BEFORE UPDATE ON payments FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert sample data with enhanced structure
INSERT INTO users (name, email, password_hash, role) VALUES
('Admin User', 'admin@dbrand.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ADMIN'),
('John Doe', 'john@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'USER'),
('Jane Smith', 'jane@example.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'USER');

-- Insert sample shoes
INSERT INTO shoes (name, brand, description, price) VALUES
('Air Max 90', 'Nike', 'Classic running shoe with Air cushioning', 120.00),
('Ultra Boost', 'Adidas', 'Responsive running shoe with Boost cushioning', 180.00),
('Chuck Taylor', 'Converse', 'Classic canvas basketball shoe', 60.00),
('Old Skool', 'Vans', 'Classic skate shoe with suede panels', 70.00);

-- Insert shoe images
INSERT INTO shoe_images (shoe_id, image_url, is_primary, display_order) VALUES
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 'https://example.com/airmax90-1.jpg', true, 1),
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 'https://example.com/airmax90-2.jpg', false, 2),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 'https://example.com/ultraboost-1.jpg', true, 1),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 'https://example.com/ultraboost-2.jpg', false, 2),
((SELECT id FROM shoes WHERE name = 'Chuck Taylor'), 'https://example.com/chucktaylor-1.jpg', true, 1),
((SELECT id FROM shoes WHERE name = 'Old Skool'), 'https://example.com/oldskool-1.jpg', true, 1);

-- Insert shoe sizes
INSERT INTO shoe_sizes (shoe_id, size, stock_count) VALUES
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 7, 10),
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 8, 15),
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 9, 12),
((SELECT id FROM shoes WHERE name = 'Air Max 90'), 10, 8),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 7, 5),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 8, 8),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 9, 10),
((SELECT id FROM shoes WHERE name = 'Ultra Boost'), 10, 6),
((SELECT id FROM shoes WHERE name = 'Chuck Taylor'), 7, 20),
((SELECT id FROM shoes WHERE name = 'Chuck Taylor'), 8, 25),
((SELECT id FROM shoes WHERE name = 'Chuck Taylor'), 9, 18),
((SELECT id FROM shoes WHERE name = 'Chuck Taylor'), 10, 15),
((SELECT id FROM shoes WHERE name = 'Old Skool'), 7, 12),
((SELECT id FROM shoes WHERE name = 'Old Skool'), 8, 14),
((SELECT id FROM shoes WHERE name = 'Old Skool'), 9, 10),
((SELECT id FROM shoes WHERE name = 'Old Skool'), 10, 8);

-- Create view for active shoes with images and sizes
CREATE VIEW active_shoes AS
SELECT 
    s.id,
    s.name,
    s.brand,
    s.description,
    s.price,
    s.created_at,
    s.updated_at,
    COALESCE(
        (SELECT image_url FROM shoe_images si WHERE si.shoe_id = s.id AND si.is_primary = true LIMIT 1),
        (SELECT image_url FROM shoe_images si WHERE si.shoe_id = s.id ORDER BY display_order LIMIT 1)
    ) as primary_image_url
FROM shoes s
WHERE s.is_active = true AND s.is_deleted = false;

-- Create view for available sizes
CREATE VIEW available_sizes AS
SELECT 
    ss.shoe_id,
    ss.size,
    ss.stock_count
FROM shoe_sizes ss
WHERE ss.is_active = true AND ss.stock_count > 0;
