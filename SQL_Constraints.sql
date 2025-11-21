CREATE DATABASE companyDB;
USE companyDB;

SHOW DATABASES;

-- Create employees table
CREATE TABLE employees(
    emp_id VARCHAR(30),
    emp_name VARCHAR(100),
    emp_salary INT,
    emp_email VARCHAR(100)
);

DESC employees;

-- Add unique constraint on employee email
ALTER TABLE employees 
ADD CONSTRAINT unique_email UNIQUE(emp_email);

DESC employees;

-- Create products table
CREATE TABLE products(
    pro_id VARCHAR(100),
    pro_name VARCHAR(100),
    pro_price INT
);

-- Add stock column
ALTER TABLE products 
ADD stock INT;

-- Rename column pro_price → unit_price
ALTER TABLE products 
CHANGE pro_price unit_price INT;

DESC products;
