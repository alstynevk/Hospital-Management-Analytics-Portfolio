SELECT COUNT(*) PatientRows FROM dbo.Patients;
SELECT COUNT(*) AdmissionRows FROM dbo.Admissions;
SELECT COUNT(*) DoctorRows FROM dbo.Doctors;
SELECT AdmissionID FROM dbo.Admissions WHERE BillingAmount<0 OR InsuranceCoverage<0 OR PatientPayable<0;
SELECT AdmissionID FROM dbo.Admissions WHERE ABS(BillingAmount-InsuranceCoverage-PatientPayable)>.01;
