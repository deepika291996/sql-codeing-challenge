 /*SQL Question 1: CREATE Table
*/
CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender CHAR(1),
    AdmissionDate DATE
);
/*SQL Question 2: ALTER – Add Column */
ALTER TABLE Patients
ADD DoctorAssigned VARCHAR(50);
/*SQL Question 3: ALTER – Modify Column*/
ALTER TABLE Patients
MODIFY PatientName VARCHAR(100);
/*SQL Question 4: RENAME Table
*/
RENAME TABLE Patients TO Patient_Info;

/*SQL Question 5: TRUNCATE vs DROP*/
TRUNCATE TABLE Patient_Info;
DROP TABLE Patient_Info;