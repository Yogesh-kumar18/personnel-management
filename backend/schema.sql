-- =============================================
-- Personnel Management System - MySQL Schema
-- =============================================
-- Run this if using MySQL instead of H2
-- Create database first: CREATE DATABASE personnel_db;
-- =============================================

CREATE DATABASE IF NOT EXISTS personnel_db;
USE personnel_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100)    NOT NULL,
    force_number    VARCHAR(50)     UNIQUE NOT NULL,
    rank            VARCHAR(50)     NOT NULL,
    group_name      VARCHAR(50),
    army_type       VARCHAR(50),
    dob             DATE,
    blood_group     VARCHAR(10),
    joining_date    DATE,
    update_pending  BOOLEAN         DEFAULT FALSE,
    pending_update_data TEXT
);

-- Leaves Table
CREATE TABLE IF NOT EXISTS leaves (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT          NOT NULL,
    leave_type  VARCHAR(20)     NOT NULL,   -- ANNUAL, SICK, CASUAL, EARNED
    balance     INT             NOT NULL DEFAULT 0,
    from_date   DATE,
    to_date     DATE,
    reason      VARCHAR(255),
    status      VARCHAR(20)     DEFAULT 'APPROVED',  -- PENDING, APPROVED, REJECTED
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Salaries Table
CREATE TABLE IF NOT EXISTS salaries (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id     BIGINT          NOT NULL,
    month       VARCHAR(30)     NOT NULL,
    basic_pay   DOUBLE,
    allowances  DOUBLE,
    deductions  DOUBLE,
    net_pay     DOUBLE,
    pdf_url     VARCHAR(255),
    created_at  DATETIME        DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- =============================================
-- Seed Data (Mock)
-- =============================================

INSERT INTO users (name, force_number, rank, group_name, army_type, dob, blood_group, joining_date)
VALUES ('Subedar Rajesh Kumar', 'IND-2341567', 'Subedar', 'Alpha', 'Infantry',
        '1985-03-14', 'B+', '2005-06-01');

INSERT INTO leaves (user_id, leave_type, balance, from_date, to_date, reason, status) VALUES
(1, 'ANNUAL', 15, '2024-05-01', '2024-05-10', 'Family vacation', 'APPROVED'),
(1, 'SICK',   7,  '2024-07-20', '2024-07-23', 'Fever and rest',  'APPROVED'),
(1, 'CASUAL', 5,  '2024-09-12', '2024-09-13', 'Personal work',   'APPROVED'),
(1, 'EARNED', 20, '2024-12-20', '2025-01-05', 'Year-end holiday','APPROVED'),
(1, 'ANNUAL', 0,  '2025-02-10', '2025-02-12', 'Home visit',      'PENDING'),
(1, 'SICK',   0,  '2025-03-05', '2025-03-07', 'Medical checkup', 'REJECTED');

INSERT INTO salaries (user_id, month, basic_pay, allowances, deductions, net_pay, pdf_url, created_at) VALUES
(1, 'March 2025',    45000, 12500, 5200, 52300, 'http://localhost:8080/mock-pdfs/salary/march_2025.pdf', '2025-03-31 10:00:00'),
(1, 'February 2025', 45000, 12500, 5100, 52400, 'http://localhost:8080/mock-pdfs/salary/feb_2025.pdf',   '2025-02-28 10:00:00'),
(1, 'January 2025',  45000, 12500, 5000, 52500, 'http://localhost:8080/mock-pdfs/salary/jan_2025.pdf',   '2025-01-31 10:00:00'),
(1, 'December 2024', 43000, 11500, 4800, 49700, 'http://localhost:8080/mock-pdfs/salary/dec_2024.pdf',   '2024-12-31 10:00:00'),
(1, 'November 2024', 43000, 11500, 4750, 49750, 'http://localhost:8080/mock-pdfs/salary/nov_2024.pdf',   '2024-11-30 10:00:00'),
(1, 'October 2024',  43000, 11500, 4700, 49800, 'http://localhost:8080/mock-pdfs/salary/oct_2024.pdf',   '2024-10-31 10:00:00');
