-- =====================================================================
--  ZyberBite - Online Food Ordering System (OFOS)
--  MySQL schema  |  Run in MySQL Workbench
-- =====================================================================

DROP DATABASE IF EXISTS zyberbite;
CREATE DATABASE zyberbite CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE zyberbite;

-- ---------------------------------------------------------------------
-- Users (Customer / Restaurant Owner / Delivery / Admin) - RBAC
-- ---------------------------------------------------------------------
CREATE TABLE users (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(120) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    phone           VARCHAR(20),
    password_hash   VARCHAR(100) NOT NULL,           -- bcrypt
    role            ENUM('CUSTOMER','OWNER','DELIVERY','ADMIN') NOT NULL DEFAULT 'CUSTOMER',
    enabled         BOOLEAN NOT NULL DEFAULT FALSE,  -- becomes true after e-mail verification
    verify_token    VARCHAR(80),
    failed_attempts INT NOT NULL DEFAULT 0,
    locked_until    DATETIME NULL,
    created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- Restaurants (owned by an OWNER, approved by ADMIN)
-- ---------------------------------------------------------------------
CREATE TABLE restaurants (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    owner_id    BIGINT,
    name        VARCHAR(150) NOT NULL,
    description TEXT,
    address     VARCHAR(255),
    image_path  VARCHAR(255),
    approved    BOOLEAN NOT NULL DEFAULT FALSE,
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rest_owner FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE SET NULL
);

-- ---------------------------------------------------------------------
-- Categories (food categories e.g. Pizza, Burgers, Drinks)
-- ---------------------------------------------------------------------
CREATE TABLE categories (
    id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- ---------------------------------------------------------------------
-- Food items (the "products" - admin/owner upload with image)
-- ---------------------------------------------------------------------
CREATE TABLE food_items (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id BIGINT,
    category_id   BIGINT,
    name          VARCHAR(150) NOT NULL,
    description   TEXT,
    price         DECIMAL(10,2) NOT NULL,
    image_path    VARCHAR(255),
    available     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_food_rest FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE,
    CONSTRAINT fk_food_cat  FOREIGN KEY (category_id)   REFERENCES categories(id)  ON DELETE SET NULL,
    INDEX idx_food_name (name),
    INDEX idx_food_price (price)
);

-- ---------------------------------------------------------------------
-- Orders + order items (the "checkout" persisted from DB cart)
-- ---------------------------------------------------------------------
CREATE TABLE orders (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id    BIGINT NOT NULL,
    total          DECIMAL(10,2) NOT NULL,
    status         ENUM('PENDING','PAID','PREPARING','OUT_FOR_DELIVERY','DELIVERED','CANCELLED')
                       NOT NULL DEFAULT 'PENDING',
    payment_method ENUM('STRIPE','COD') NOT NULL DEFAULT 'STRIPE',
    payment_ref    VARCHAR(120),
    address        VARCHAR(255),
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_cust FOREIGN KEY (customer_id) REFERENCES users(id),
    INDEX idx_order_status (status),
    INDEX idx_order_created (created_at)
);

CREATE TABLE order_items (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id     BIGINT NOT NULL,
    food_item_id BIGINT,
    item_name    VARCHAR(150) NOT NULL,
    unit_price   DECIMAL(10,2) NOT NULL,
    quantity     INT NOT NULL,
    CONSTRAINT fk_oi_order FOREIGN KEY (order_id)     REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_oi_food  FOREIGN KEY (food_item_id) REFERENCES food_items(id) ON DELETE SET NULL
);

-- ---------------------------------------------------------------------
-- Persistent (DB) cart  - SRS "Cart (Session cart & db cart)"
-- ---------------------------------------------------------------------
CREATE TABLE cart_items (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id      BIGINT NOT NULL,
    food_item_id BIGINT NOT NULL,
    quantity     INT NOT NULL DEFAULT 1,
    CONSTRAINT fk_cart_user FOREIGN KEY (user_id)      REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_cart_food FOREIGN KEY (food_item_id) REFERENCES food_items(id) ON DELETE CASCADE,
    UNIQUE KEY uq_user_food (user_id, food_item_id)
);

-- =====================================================================
-- SEED DATA
-- =====================================================================
-- Admin login: admin@zyberbite.com / Admin@123
-- (bcrypt hash for "Admin@123", cost 12)
INSERT INTO users (full_name, email, phone, password_hash, role, enabled)
VALUES ('System Admin', 'admin@zyberbite.com', '0770000000',
        '$2a$12$e3pUYM8X1lJ8wXxIuRY9SO0a6V8m3aOq8Z9k4Z5q1l8mWqV0Zr8oW', 'ADMIN', TRUE);

INSERT INTO categories (name) VALUES ('Pizza'),('Burgers'),('Rice & Curry'),('Drinks'),('Desserts');

INSERT INTO restaurants (owner_id, name, description, address, approved)
VALUES (NULL, 'ZyberBite Kitchen', 'Demo restaurant for the OFOS project', 'Matara, Sri Lanka', TRUE);

INSERT INTO food_items (restaurant_id, category_id, name, description, price, image_path, available) VALUES
 (1, 1, 'Margherita Pizza', 'Classic cheese & tomato', 1850.00, 'assets/uploads/pizza.jpg', TRUE),
 (1, 2, 'Chicken Burger',   'Crispy chicken fillet',   1200.00, 'assets/uploads/burger.jpg', TRUE),
 (1, 3, 'Chicken Rice & Curry', 'Sri Lankan rice & curry', 950.00, 'assets/uploads/ricecurry.jpg', TRUE),
 (1, 4, 'Iced Coffee',      'Cold brew with milk',     650.00,  'assets/uploads/coffee.jpg', TRUE),
 (1, 5, 'Chocolate Cake',   'Rich chocolate slice',    750.00,  'assets/uploads/cake.jpg', TRUE);
