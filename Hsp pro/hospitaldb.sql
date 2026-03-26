CREATE DATABASE HospitalDB;

USE HospitalDB;



CREATE TABLE Doctors(

doctor_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
specialization VARCHAR(100),
phone VARCHAR(20),
email VARCHAR(100)

);



CREATE TABLE Patients(

patient_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
gender VARCHAR(10),
age INT,
phone VARCHAR(20),
address TEXT

);



CREATE TABLE Appointments(

appointment_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT,
doctor_id INT,
appointment_date DATETIME,
status VARCHAR(50),

FOREIGN KEY(patient_id) REFERENCES Patients(patient_id),
FOREIGN KEY(doctor_id) REFERENCES Doctors(doctor_id)

);



CREATE TABLE Medicines(

medicine_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
stock INT,
expiry_date DATE,
price DECIMAL(10,2)

);



CREATE TABLE Bills(

bill_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT,
amount DECIMAL(10,2),
bill_date DATETIME,

FOREIGN KEY(patient_id) REFERENCES Patients(patient_id)

);



INSERT INTO Doctors(name,specialization,phone,email)
VALUES
('Dr Ravi Kumar','Cardiologist','9876543210','ravi@hospital.com'),
('Dr Meena Sharma','Dermatologist','9876543222','meena@hospital.com');



INSERT INTO Patients(name,gender,age,phone,address)
VALUES
('Rahul','Male',30,'9000000000','Chennai'),
('Anita','Female',25,'9888888888','Bangalore');



INSERT INTO Medicines(name,stock,expiry_date,price)
VALUES
('Paracetamol',200,'2027-05-01',5.00),
('Amoxicillin',100,'2026-11-01',15.00);