-- Створюємо базу і вибираємо її
CREATE DATABASE IF NOT EXISTS repair_service;
USE repair_service;

-- Таблиця клієнтів
CREATE TABLE IF NOT EXISTS clients (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(50),
    first_name VARCHAR(50),
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(100),
    registration_date DATE,
    address VARCHAR(150)
);

-- Таблиця пристроїв
CREATE TABLE IF NOT EXISTS devices (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    device_type VARCHAR(50),
    brand VARCHAR(50),
    model VARCHAR(50),
    serial_number VARCHAR(50) UNIQUE,
    problem_description TEXT,
    purchase_date DATE,
    client_id INT,
    FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE
);

-- Таблиця працівників
CREATE TABLE IF NOT EXISTS employees (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(50),
    first_name VARCHAR(50),
    position VARCHAR(50),
    phone VARCHAR(20),
    hire_date DATE,
    salary DECIMAL(10,2)
);

-- Таблиця замовлень
CREATE TABLE IF NOT EXISTS orders (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    completion_date DATE,
    status VARCHAR(50),
    total_price DECIMAL(10,2),
    client_id INT,
    device_id INT,
    employee_id INT,
    FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE CASCADE,
    FOREIGN KEY (device_id) REFERENCES devices(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE SET NULL
);

-- Таблиця послуг
CREATE TABLE IF NOT EXISTS services (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100),
    description TEXT,
    base_price DECIMAL(10,2),
    duration_minutes INT
);

-- Таблиця для зв'язку замовлень і послуг (M:N)
CREATE TABLE IF NOT EXISTS orders_services (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    service_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE
);
