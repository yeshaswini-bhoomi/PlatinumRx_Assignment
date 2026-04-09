CREATE DATABASE clinic;
show databases;

use clinic;

-- CLINICS TABLE
CREATE TABLE clinics (
  cid VARCHAR(50),
  clinic_name VARCHAR(100),
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(100)
);

-- CUSTOMER TABLE
CREATE TABLE customer (
  uid VARCHAR(50),
  name VARCHAR(100),
  mobile VARCHAR(15)
);

-- CLINIC SALES TABLE
CREATE TABLE clinic_sales (
  oid VARCHAR(50),
  uid VARCHAR(50),
  cid VARCHAR(50),
  amount FLOAT,
  datetime DATETIME,
  sales_channel VARCHAR(50)
);

-- EXPENSES TABLE
CREATE TABLE expenses (
  eid VARCHAR(50),
  cid VARCHAR(50),
  description VARCHAR(255),
  amount FLOAT,
  datetime DATETIME
);

-- CLINICS TABLE
INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ Clinic', 'Hyderabad', 'Telangana', 'India'),
('cnc-0100002', 'ABC Clinic', 'Bangalore', 'Karnataka', 'India');

-- CUSTOMER TABLE
INSERT INTO customer VALUES
('bk-09f3e-95hj', 'Jon Doe', '9999999999'),
('bk-02ab3-88xy', 'Alice', '8888888888');

-- CLINIC SALES TABLE
INSERT INTO clinic_sales VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'online'),
('ord-00100-00101', 'bk-02ab3-88xy', 'cnc-0100002', 15000, '2021-09-24 10:00:00', 'offline'),
('ord-00100-00102', 'bk-09f3e-95hj', 'cnc-0100001', 10000, '2021-10-01 09:00:00', 'online');

-- EXPENSES TABLE
INSERT INTO expenses VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'maintenance', 1000, '2021-09-24 08:00:00'),
('exp-0100-00102', 'cnc-0100001', 'equipment', 2000, '2021-10-01 08:00:00');