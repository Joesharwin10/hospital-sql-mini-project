CREATE DATABASE hospital_project;
USE hospital_project;

CREATE TABLE departments (
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50)
);

CREATE TABLE doctors (
doctor_id INT PRIMARY KEY AUTO_INCREMENT,
doctor_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE patients (
patient_id INT PRIMARY KEY AUTO_INCREMENT,
patient_name VARCHAR(50),
gender VARCHAR(10),
age INT,
phone VARCHAR(15)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    diagnosis VARCHAR(100),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    treatment_name VARCHAR(100),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

CREATE TABLE billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

DESCRIBE departments;
DESCRIBE doctors;
DESCRIBE patients;
DESCRIBE appointments;
DESCRIBE billing;
DESCRIBE treatments;

INSERT INTO departments (department_name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics');
SELECT * FROM departments;

INSERT INTO doctors (doctor_name,department_id,salary)VALUES
('Dr.smith',1,10000),
('Dr.Walter White',2,50000),
('Dr.Mike',3,1004),
('Dr.James',4,3902);
SELECT * FROM doctors;

INSERT INTO patients (patient_id,patient_name,gender,age,phone)VALUES
(1,'Arul','Male',30,9876543210),
(2,'Shine','Male',45,9123456780),
(3,'Prasanna','Male',70,9988776655),
(4,'Thomas Shelby','Male',70,9090909090);
SELECT * FROM patients;

INSERT INTO appointments (patient_id, doctor_id, appointment_date, diagnosis) VALUES
(1, 1, '2026-02-01', 'Heart Pain'),
(2, 2, '2026-02-02', 'Migraine'),
(3, 3, '2026-02-03', 'Fracture'),
(4, 1, '2026-02-05', 'Chest Pain');
SELECT * FROM appointments;

INSERT INTO treatments (appointment_id, treatment_name, cost) VALUES
(1, 'ECG', 5000),
(2, 'Brain Scan', 8000),
(3, 'X-Ray', 3000),
(4, 'Blood Test', 2000);
SELECT * FROM treatments;

INSERT INTO billing (appointment_id, total_amount, payment_status) VALUES
(1, 5000, 'Paid'),
(2, 8000, 'Pending'),
(3, 3000, 'Paid'),
(4, 2000, 'Paid');
SELECT * FROM billing;

SELECT 
p.patient_name,
d.doctor_name,
a.diagnosis,
a.appointment_date
FROM appointments a
JOIN patients p ON a.patient_id= p.patient_id
JOIN doctors d ON a.doctor_id= d.doctor_id;

SELECT
d.doctor_name,
COUNT(a.appointment_id)AS total_patients
FROM doctors d
JOIN appointments a ON d.doctor_id=a.doctor_id
GROUP BY d.doctor_name;

SELECT 
d.doctor_name,
sum(b.total_amount)AS total_revenue
FROM doctors d
JOIN appointments a ON d.doctor_id=a.doctor_id
JOIN billing b ON a.appointment_id=b.appointment_id
GROUP BY d.doctor_name;










