# Power BI build guide
1. Get Data → Text/CSV; import all three files from `data/`.
2. Set IDs to Whole Number, dates to Date, billing fields to Decimal Number. Trim/clean text and check nulls/duplicates in Power Query.
3. Relationships: Patients[PatientID] 1:* Admissions[PatientID]; Doctors[DoctorID] 1:* Admissions[DoctorID]. Create Calendar using the DAX file and relate Calendar[Date] to Admissions[AdmissionDate].
4. Add measures from `Hospital_KPI_Measures.dax`.
5. Build pages: Executive Overview (KPI cards, monthly revenue, department revenue, admission type); Clinical Operations (LOS, room mix, outcomes, readmissions); Patient Profile (age, gender, city); Financial Performance (gross, insurance, payable, room-type bill).
6. Add slicers for date, department, city, admission type and room type. Do not publish patient-level identifying data.

PNG files in screenshots are generated portfolio mockups based on this dataset, not screenshots captured from Power BI Desktop.
