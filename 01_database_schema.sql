CREATE DATABASE HospitalAnalytics;
GO
USE HospitalAnalytics;
GO
CREATE TABLE dbo.Patients(PatientID INT PRIMARY KEY,Age TINYINT NOT NULL,Gender VARCHAR(10),City VARCHAR(50),BloodGroup VARCHAR(5),RegistrationDate DATE);
CREATE TABLE dbo.Doctors(DoctorID INT PRIMARY KEY,DoctorName VARCHAR(100),Specialty VARCHAR(50));
CREATE TABLE dbo.Admissions(AdmissionID INT PRIMARY KEY,PatientID INT NOT NULL,Department VARCHAR(50),AdmissionDate DATE,DischargeDate DATE,LengthOfStayDays INT,AdmissionType VARCHAR(20),DischargeStatus VARCHAR(20),RoomType VARCHAR(30),DoctorID INT,BillingAmount DECIMAL(12,2),InsuranceCoverage DECIMAL(12,2),PatientPayable DECIMAL(12,2),Readmission30Day BIT,FOREIGN KEY(PatientID) REFERENCES dbo.Patients(PatientID),FOREIGN KEY(DoctorID) REFERENCES dbo.Doctors(DoctorID));

