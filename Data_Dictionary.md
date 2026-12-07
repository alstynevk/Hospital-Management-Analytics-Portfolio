# Data dictionary
Patients: PatientID (PK), Age, Gender, City, BloodGroup, RegistrationDate.
Doctors: DoctorID (PK), DoctorName, Specialty.
Admissions: AdmissionID (PK), PatientID and DoctorID (FK), Department, AdmissionDate, DischargeDate, LengthOfStayDays, AdmissionType, DischargeStatus, RoomType, BillingAmount, InsuranceCoverage, PatientPayable, Readmission30Day.
All records are fictional. PatientPayable = BillingAmount - InsuranceCoverage. Readmission30Day is a simulated flag, not a clinically validated outcome.
