USE HospitalAnalytics;
GO
CREATE OR ALTER PROCEDURE dbo.usp_DepartmentKPI @StartDate DATE,@EndDate DATE AS BEGIN SET NOCOUNT ON; SELECT Department,COUNT(*) Admissions,SUM(BillingAmount) GrossRevenue,AVG(CAST(LengthOfStayDays AS DECIMAL(10,2))) AvgLOS FROM dbo.Admissions WHERE AdmissionDate>=@StartDate AND AdmissionDate<DATEADD(DAY,1,@EndDate) GROUP BY Department ORDER BY GrossRevenue DESC; END;
GO

