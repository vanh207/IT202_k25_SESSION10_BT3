CREATE DATABASE HospitalManagement;
USE HospitalManagement;

-- 1. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL
);

-- 2. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    birth_year INT
);

-- 3. Bảng Hóa đơn (Invoices)
CREATE TABLE Invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    dept_id INT,
    amount DECIMAL(15, 2),
    invoice_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments (dept_name) VALUES ('Khoa Nội'), ('Khoa Ngoại'), ('Khoa Nhi');

INSERT INTO Patients (full_name, gender, birth_year) VALUES 
('Nguyễn Văn A', 'Nam', 1990), ('Trần Thị B', 'Nữ', 1985), 
('Lê Văn C', 'Nam', 2015), ('Phạm Minh D', 'Nam', 1992);

INSERT INTO Invoices (patient_id, dept_id, amount, invoice_date) VALUES 
(1, 1, 500000, '2026-05-01'), 
(2, 1, 300000, '2026-05-01'),
(3, 3, 200000, '2026-05-02'),
(4, 2, 1500000, '2026-05-02'),
(1, 1, 450000, '2026-05-03');

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.dept_name AS 'Tên Khoa',
    COUNT(DISTINCT i.patient_id) AS 'Tổng số bệnh nhân',
    SUM(i.amount) AS 'Tổng doanh thu'
FROM Departments d
LEFT JOIN Invoices i ON d.dept_id = i.dept_id
GROUP BY d.dept_id, d.dept_name;

SELECT * FROM Department_Revenue_View;

-- Cố gắng cập nhật doanh thu trực tiếp trên View
UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 10000000 
WHERE `Tên Khoa` = 'Khoa Nội';