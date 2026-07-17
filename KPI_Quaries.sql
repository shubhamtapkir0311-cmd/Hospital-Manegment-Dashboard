use health;
SELECT AVG(DATEDIFF(STR_TO_DATE(AdmissionDate, '%d-%m-%Y'),
                    STR_TO_DATE(RegistrationDate, '%d-%m-%Y'))) AS Avg_Wait_Time
FROM admissions a
JOIN registration r ON a.PatientID = r.PatientID;

SELECT AVG(DATEDIFF(STR_TO_DATE(DischargeDate, '%d-%m-%Y'),
                    STR_TO_DATE(AdmissionDate, '%d-%m-%Y'))) AS Avg_Length_Of_Stay
FROM admissions;

SELECT AVG(DATEDIFF(STR_TO_DATE(DischargeDate, '%d-%m-%Y'),
                    STR_TO_DATE(AdmissionDate, '%d-%m-%Y'))) AS Avg_Occupancy_Time
FROM admissions;

SELECT AVG(DATEDIFF(STR_TO_DATE(a.DischargeDate, '%d-%m-%Y'),
                    STR_TO_DATE(r.RegistrationDate, '%d-%m-%Y'))) AS Avg_Turnaround_Time
FROM admissions a
JOIN registration r ON a.PatientID = r.PatientID;


