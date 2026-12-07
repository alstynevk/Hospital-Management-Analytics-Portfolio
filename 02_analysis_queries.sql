USE HospitalAnalytics;
GO

-- Query 01
SELECT COUNT(*) AS TotalAdmissions FROM dbo.Admissions;
GO

-- Query 02
SELECT COUNT(DISTINCT PatientID) AS UniquePatients FROM dbo.Admissions;
GO

-- Query 03
SELECT Department,SUM(BillingAmount) Revenue FROM dbo.Admissions GROUP BY Department ORDER BY Revenue DESC;
GO

-- Query 04
SELECT YEAR(AdmissionDate) [Year],MONTH(AdmissionDate) [Month],COUNT(*) Admissions FROM dbo.Admissions GROUP BY YEAR(AdmissionDate),MONTH(AdmissionDate) ORDER BY 1,2;
GO

-- Query 05
SELECT Department,AVG(CAST(LengthOfStayDays AS DECIMAL(10,2))) AvgLOS FROM dbo.Admissions GROUP BY Department;
GO

-- Query 06
SELECT RoomType,COUNT(*) Admissions FROM dbo.Admissions GROUP BY RoomType;
GO

-- Query 07
SELECT CAST(100.0*SUM(CAST(Readmission30Day AS INT))/COUNT(*) AS DECIMAL(5,2)) ReadmissionPct FROM dbo.Admissions;
GO

-- Query 08
SELECT City,Gender,COUNT(*) Patients FROM dbo.Patients GROUP BY City,Gender;
GO

-- Query 09
SELECT SUM(InsuranceCoverage) InsurancePaid,SUM(BillingAmount) GrossBilling FROM dbo.Admissions;
GO

-- Query 10
SELECT TOP 10 d.DoctorName,COUNT(*) Admissions FROM dbo.Admissions a JOIN dbo.Doctors d ON a.DoctorID=d.DoctorID GROUP BY d.DoctorName ORDER BY Admissions DESC;
GO

-- Query 11
SELECT DischargeStatus,COUNT(*) Cases FROM dbo.Admissions GROUP BY DischargeStatus;
GO

-- Query 12
SELECT Department,COUNT(*) EmergencyCases FROM dbo.Admissions WHERE AdmissionType='Emergency' GROUP BY Department;
GO

-- Query 13
SELECT TOP 20 AdmissionID,PatientID,BillingAmount FROM dbo.Admissions ORDER BY BillingAmount DESC;
GO

-- Query 14
SELECT PatientID,COUNT(*) Visits FROM dbo.Admissions GROUP BY PatientID HAVING COUNT(*)>1;
GO

-- Query 15
WITH M AS(SELECT DATEFROMPARTS(YEAR(AdmissionDate),MONTH(AdmissionDate),1) Mth,SUM(BillingAmount) Revenue FROM dbo.Admissions GROUP BY DATEFROMPARTS(YEAR(AdmissionDate),MONTH(AdmissionDate),1)) SELECT *,SUM(Revenue) OVER(ORDER BY Mth) RunningRevenue FROM M;
GO

-- Query 16
SELECT Department,SUM(BillingAmount) Revenue,DENSE_RANK() OVER(ORDER BY SUM(BillingAmount) DESC) RevenueRank FROM dbo.Admissions GROUP BY Department;
GO

-- Query 17
SELECT * FROM dbo.Admissions WHERE Readmission30Day=1;
GO

-- Query 18
SELECT AdmissionDate,COUNT(*) Admissions FROM dbo.Admissions GROUP BY AdmissionDate;
GO

-- Query 19
SELECT RoomType,AVG(BillingAmount) AvgBill FROM dbo.Admissions GROUP BY RoomType;
GO

-- Query 20
SELECT AdmissionID FROM dbo.Admissions WHERE ABS(BillingAmount-InsuranceCoverage-PatientPayable)>.01;
GO

-- Query 21
SELECT SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) MissingDepartment FROM dbo.Admissions;
GO

-- Query 22
SELECT Department,FORMAT(AdmissionDate,'yyyy-MM') [Month],COUNT(*) Admissions FROM dbo.Admissions GROUP BY Department,FORMAT(AdmissionDate,'yyyy-MM');
GO

-- Query 23
SELECT CASE WHEN Age<18 THEN '0-17' WHEN Age<36 THEN '18-35' WHEN Age<61 THEN '36-60' ELSE '61+' END AgeBand,COUNT(*) Patients FROM dbo.Patients GROUP BY CASE WHEN Age<18 THEN '0-17' WHEN Age<36 THEN '18-35' WHEN Age<61 THEN '36-60' ELSE '61+' END;
GO

-- Query 24
SELECT DischargeStatus,AVG(CAST(LengthOfStayDays AS DECIMAL(10,2))) AvgStay FROM dbo.Admissions GROUP BY DischargeStatus;
GO

-- Query 25
SELECT AVG(BillingAmount) AvgRevenuePerAdmission FROM dbo.Admissions;
GO

-- Query 26
WITH D AS(SELECT Department,COUNT(*) Admissions,SUM(BillingAmount) Revenue,AVG(CAST(LengthOfStayDays AS DECIMAL(10,2))) AvgLOS FROM dbo.Admissions GROUP BY Department) SELECT *,Revenue/NULLIF(Admissions,0) RevenuePerAdmission FROM D;
GO

-- Query 27
WITH M AS(SELECT DATEFROMPARTS(YEAR(AdmissionDate),MONTH(AdmissionDate),1) Mth,SUM(BillingAmount) Revenue FROM dbo.Admissions GROUP BY DATEFROMPARTS(YEAR(AdmissionDate),MONTH(AdmissionDate),1)) SELECT Mth,Revenue,LAG(Revenue) OVER(ORDER BY Mth) PreviousMonth FROM M;
GO

-- Query 28
SELECT d.DoctorName,a.Department,COUNT(*) Admissions FROM dbo.Admissions a JOIN dbo.Doctors d ON a.DoctorID=d.DoctorID GROUP BY d.DoctorName,a.Department;
GO

-- Query 29
SELECT p.City,COUNT(*) Admissions FROM dbo.Admissions a JOIN dbo.Patients p ON a.PatientID=p.PatientID GROUP BY p.City ORDER BY Admissions DESC;
GO

-- Query 30
SELECT COUNT(*) InvalidStay FROM dbo.Admissions WHERE DischargeDate<AdmissionDate OR LengthOfStayDays<0;
GO
