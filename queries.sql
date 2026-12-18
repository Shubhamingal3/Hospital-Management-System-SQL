-- HOSPITAL MANAGEMENT SYSTEM
-- Sample Data and 25 SQL Queries

-- INSERT PATIENTS
INSERT INTO Patients VALUES
(1, 'Rahul', 25, 'Male', '9876543210'),
(2, 'Priya', 30, 'Female', '9876543211'),
(3, 'Amit', 40, 'Male', '9876543212');

-- INSERT DOCTORS
INSERT INTO Doctors VALUES
(101, 'Dr. Sharma', 'Cardiologist'),
(102, 'Dr. Mehta', 'Dentist'),
(103, 'Dr. Patil', 'Neurologist');

-- INSERT APPOINTMENTS
INSERT INTO Appointments VALUES
(201, 1, 101, '2026-12-20', '10:30:00', 'Booked'),
(202, 2, 102, '2026-12-21', '11:00:00', 'Completed'),
(203, 3, 103, '2026-12-22', '12:00:00', 'Booked');

-- INSERT MEDICAL RECORDS
INSERT INTO Medical_Records VALUES
(301, 1, 101, 'Heart Problem', 'Medication', '2026-12-20'),
(302, 2, 102, 'Tooth Pain', 'Dental Treatment', '2026-12-21'),
(303, 3, 103, 'Migraine', 'Medicine', '2026-12-22');

-- INSERT BILLING
INSERT INTO Billing VALUES
(401, 1, 201, 5000, 'Paid', '2026-12-20'),
(402, 2, 202, 2000, 'Pending', '2026-12-21'),
(403, 3, 203, 3000, 'Paid', '2026-12-22');


-- QUERY 1: Display all patients
SELECT * FROM Patients;

-- QUERY 2: Display all doctors
SELECT * FROM Doctors;

-- QUERY 3: Display all appointments
SELECT * FROM Appointments;

-- QUERY 4: Display medical records
SELECT * FROM Medical_Records;

-- QUERY 5: Display billing details
SELECT * FROM Billing;

-- QUERY 6: Patients older than 25
SELECT * FROM Patients
WHERE Age > 25;

-- QUERY 7: Sort patients by age
SELECT * FROM Patients
ORDER BY Age DESC;

-- QUERY 8: Count total patients
SELECT COUNT(*) AS Total_Patients
FROM Patients;

-- QUERY 9: Find average patient age
SELECT AVG(Age) AS Average_Age
FROM Patients;

-- QUERY 10: Find highest patient age
SELECT MAX(Age) AS Highest_Age
FROM Patients;

-- QUERY 11: Find lowest patient age
SELECT MIN(Age) AS Lowest_Age
FROM Patients;

-- QUERY 12: Find total paid revenue
SELECT SUM(Total_Amount) AS Total_Revenue
FROM Billing
WHERE Payment_Status = 'Paid';

-- QUERY 13: INNER JOIN
SELECT Patients.Patient_Name,
       Doctors.Doctor_Name
FROM Patients
INNER JOIN Appointments
ON Patients.Patient_ID = Appointments.Patient_ID
INNER JOIN Doctors
ON Appointments.Doctor_ID = Doctors.Doctor_ID;

-- QUERY 14: LEFT JOIN
SELECT Doctors.Doctor_Name,
       Appointments.Appointment_ID
FROM Doctors
LEFT JOIN Appointments
ON Doctors.Doctor_ID = Appointments.Doctor_ID;

-- QUERY 15
