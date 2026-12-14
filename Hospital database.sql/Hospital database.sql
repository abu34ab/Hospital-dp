-- =====================================================
-- Hospital Information System (HIS) - Patient Medical History
-- Database: MySQL   |   8 patients, 5 hospitals, insurance
-- Contents: tables, sample data, views, queries
-- =====================================================

CREATE TABLE Hospital (
    HospitalID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    Type VARCHAR(30)
);

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    DOB DATE,
    Gender VARCHAR(10),
    Address VARCHAR(200),
    Phone VARCHAR(20)
);

CREATE TABLE MedicalRecord (
    RecordID INT PRIMARY KEY,
    PatientID INT,
    Allergies VARCHAR(200),
    BloodType VARCHAR(5),
    ChronicConditions VARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

CREATE TABLE Insurance (
    InsuranceID INT PRIMARY KEY,
    PatientID INT,
    Company VARCHAR(100),
    PolicyNumber VARCHAR(30),
    CoverageClass VARCHAR(10),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Specialization VARCHAR(100),
    Department VARCHAR(100)
);

CREATE TABLE Visit (
    VisitID INT PRIMARY KEY,
    PatientID INT,
    HospitalID INT,
    VisitDate DATE,
    VisitTime TIME,
    Reason VARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (HospitalID) REFERENCES Hospital(HospitalID)
);

CREATE TABLE Diagnosis (
    DiagnosisID INT PRIMARY KEY,
    VisitID INT,
    DoctorID INT,
    ICDCode VARCHAR(20),
    Description VARCHAR(200),
    Status VARCHAR(30),
    FOREIGN KEY (VisitID) REFERENCES Visit(VisitID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Treatments (
    TreatmentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Dosage VARCHAR(50),
    Frequency VARCHAR(50),
    Duration VARCHAR(50),
    Notes VARCHAR(200)
);

CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    DiagnosisID INT,
    TreatmentID INT,
    Quantity INT,
    Instructions VARCHAR(200),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (DiagnosisID) REFERENCES Diagnosis(DiagnosisID),
    FOREIGN KEY (TreatmentID) REFERENCES Treatments(TreatmentID)
);

CREATE TABLE LabResults (
    LabResultID INT PRIMARY KEY,
    VisitID INT,
    TestName VARCHAR(100),
    TestDate DATE,
    Results VARCHAR(200),
    Notes VARCHAR(200),
    FOREIGN KEY (VisitID) REFERENCES Visit(VisitID)
);

CREATE TABLE Procedures (
    ProcedureID INT PRIMARY KEY,
    VisitID INT,
    ProcedureName VARCHAR(100),
    ProcedureDate DATE,
    Outcome VARCHAR(200),
    FOREIGN KEY (VisitID) REFERENCES Visit(VisitID)
);

-- ---------------- Sample data ----------------

INSERT INTO Hospital VALUES
(1, 'Al Amal General Hospital', 'Riyadh', 'Government'),
(2, 'Noor Specialist Hospital', 'Jeddah', 'Private'),
(3, 'City Medical Center', 'Dammam', 'Private'),
(4, 'Riyadh Care Hospital', 'Riyadh', 'Private'),
(5, 'Red Sea Hospital', 'Jeddah', 'Government');

INSERT INTO Patient VALUES
(1, 'Ahmed Ali', '1990-05-12', 'Male', 'Riyadh', '0501111111'),
(2, 'Sara Hassan', '1985-09-30', 'Female', 'Jeddah', '0502222222'),
(3, 'Mohammed Alotaibi', '1972-03-18', 'Male', 'Dammam', '0503333333'),
(4, 'Fatima Alzahrani', '1998-11-02', 'Female', 'Riyadh', '0504444444'),
(5, 'Khalid Alshammari', '1965-07-25', 'Male', 'Riyadh', '0505555555'),
(6, 'Noura Alqahtani', '2001-01-14', 'Female', 'Jeddah', '0506666666'),
(7, 'Abdullah Alharbi', '1980-12-05', 'Male', 'Dammam', '0507777777'),
(8, 'Maha Aldossari', '1993-04-22', 'Female', 'Riyadh', '0508888888');

INSERT INTO MedicalRecord VALUES
(1, 1, 'Penicillin', 'O+', 'Diabetes'),
(2, 2, 'None', 'A-', 'Asthma'),
(3, 3, 'None', 'B+', 'Hypertension'),
(4, 4, 'Sulfa drugs', 'O-', 'Migraine'),
(5, 5, 'None', 'A+', 'Heart disease, high cholesterol'),
(6, 6, 'Latex', 'AB+', 'None'),
(7, 7, 'Ibuprofen', 'O+', 'Diabetes, hypertension'),
(8, 8, 'Penicillin', 'B-', 'Asthma');

INSERT INTO Insurance VALUES
(1, 1, 'Gulf Health Insurance', 'POL-100234', 'A', '2026-01-01', '2026-12-31'),
(2, 2, 'National Care Insurance', 'POL-200551', 'VIP', '2026-03-01', '2027-02-28'),
(3, 4, 'Al Wafa Insurance', 'POL-300872', 'B', '2025-06-01', '2026-05-31'),
(4, 5, 'Gulf Health Insurance', 'POL-100980', 'VIP', '2026-01-01', '2026-12-31'),
(5, 7, 'National Care Insurance', 'POL-200777', 'A', '2026-02-01', '2027-01-31'),
(6, 8, 'Al Wafa Insurance', 'POL-300145', 'C', '2026-04-01', '2027-03-31');

INSERT INTO Doctor VALUES
(1, 'Dr. Khalid Alharbi', 'Cardiology', 'Heart Center'),
(2, 'Dr. Noura Alsaeed', 'Internal Medicine', 'Clinics'),
(3, 'Dr. Omar Aldosari', 'Surgery', 'Surgery Dept'),
(4, 'Dr. Huda Almutairi', 'Endocrinology', 'Diabetes Clinic'),
(5, 'Dr. Faisal Alqahtani', 'Pulmonology', 'Chest Clinic'),
(6, 'Dr. Layla Alshehri', 'Orthopedics', 'Bone Center'),
(7, 'Dr. Yousef Alzahrani', 'Neurology', 'Neuro Clinic');

INSERT INTO Visit VALUES
(1, 1, 1, '2026-01-10', '10:30', 'Chest pain'),
(2, 1, 2, '2026-06-02', '09:15', 'High blood sugar'),
(3, 1, 1, '2026-11-01', '11:00', 'Follow-up'),
(4, 1, 4, '2025-08-20', '14:00', 'Fever and cough'),
(5, 2, 3, '2026-11-03', '12:00', 'Breathing difficulty'),
(6, 2, 2, '2026-03-15', '16:30', 'Asthma attack'),
(7, 3, 3, '2026-02-08', '08:45', 'Headache and dizziness'),
(8, 3, 5, '2026-09-14', '10:00', 'Blood pressure check'),
(9, 3, 1, '2025-05-30', '13:20', 'Knee pain'),
(10, 4, 4, '2026-04-11', '11:30', 'Severe migraine'),
(11, 4, 2, '2026-10-05', '15:00', 'Stomach pain'),
(12, 5, 1, '2026-01-22', '09:00', 'Chest tightness'),
(13, 5, 1, '2026-07-19', '10:15', 'Heart follow-up'),
(14, 5, 5, '2026-10-28', '19:30', 'Emergency chest pain'),
(15, 6, 2, '2026-08-09', '12:10', 'Sore throat'),
(16, 6, 4, '2026-12-01', '17:00', 'Fall with wrist injury'),
(17, 7, 3, '2026-03-03', '09:30', 'High blood sugar'),
(18, 7, 3, '2026-09-21', '09:30', 'Diabetes follow-up'),
(19, 7, 5, '2026-06-17', '21:00', 'Severe stomach pain'),
(20, 8, 4, '2026-05-06', '14:15', 'Shortness of breath'),
(21, 8, 1, '2026-11-18', '10:45', 'Asthma follow-up');

INSERT INTO Diagnosis VALUES
(1, 1, 1, 'I20.9', 'Angina pectoris', 'Under treatment'),
(2, 2, 4, 'E11.9', 'Type 2 diabetes', 'Active'),
(3, 3, 1, 'I20.9', 'Angina pectoris', 'Improved'),
(4, 4, 2, 'J20.9', 'Acute bronchitis', 'Resolved'),
(5, 5, 5, 'J45.9', 'Asthma', 'Under treatment'),
(6, 6, 5, 'J45.901', 'Asthma attack', 'Resolved'),
(7, 7, 7, 'G44.2', 'Tension headache', 'Resolved'),
(8, 8, 2, 'I10', 'Essential hypertension', 'Active'),
(9, 9, 6, 'M17.9', 'Knee osteoarthritis', 'Under treatment'),
(10, 10, 7, 'G43.9', 'Migraine', 'Active'),
(11, 11, 2, 'K29.7', 'Gastritis', 'Resolved'),
(12, 12, 1, 'I25.9', 'Coronary artery disease', 'Active'),
(13, 13, 1, 'I25.9', 'Coronary artery disease', 'Improved'),
(14, 14, 1, 'I21.9', 'Acute myocardial infarction', 'Under treatment'),
(15, 15, 2, 'J02.9', 'Acute pharyngitis', 'Resolved'),
(16, 16, 6, 'S52.5', 'Wrist fracture', 'Under treatment'),
(17, 17, 4, 'E11.9', 'Type 2 diabetes', 'Active'),
(18, 18, 4, 'E11.9', 'Type 2 diabetes', 'Improved'),
(19, 19, 2, 'K30', 'Dyspepsia', 'Resolved'),
(20, 20, 5, 'J45.9', 'Asthma', 'Active'),
(21, 21, 5, 'J45.9', 'Asthma', 'Improved');

INSERT INTO Treatments VALUES
(1, 'Aspirin', '81 mg', 'Once daily', 'Long term', 'After meals'),
(2, 'Metformin', '500 mg', 'Twice daily', 'Long term', 'With food'),
(3, 'Ventolin', '2 puffs', 'When needed', 'Long term', 'Inhaler'),
(4, 'Atorvastatin', '20 mg', 'Once daily', 'Long term', 'At night'),
(5, 'Amlodipine', '5 mg', 'Once daily', 'Long term', 'Morning'),
(6, 'Insulin glargine', '20 units', 'Once daily', 'Long term', 'Injection'),
(7, 'Ibuprofen', '400 mg', 'Three times daily', '7 days', 'After meals'),
(8, 'Azithromycin', '500 mg', 'Once daily', '3 days', 'Finish the course'),
(9, 'Omeprazole', '20 mg', 'Once daily', '14 days', 'Before breakfast'),
(10, 'Sumatriptan', '50 mg', 'When needed', 'Long term', 'At migraine onset'),
(11, 'Paracetamol', '500 mg', 'Every 6 hours', '5 days', 'For pain'),
(12, 'Seretide', '250/25 mcg', 'Twice daily', 'Long term', 'Inhaler');

INSERT INTO Prescription VALUES
(1, 1, 1, 30, 'One tablet daily', '2026-01-10', NULL),
(2, 2, 2, 60, 'Morning and evening with food', '2026-06-02', NULL),
(3, 3, 4, 30, 'Take at night', '2026-11-01', NULL),
(4, 4, 8, 3, 'Finish the full course', '2025-08-20', '2025-08-23'),
(5, 5, 3, 1, 'Use when short of breath', '2026-11-03', NULL),
(6, 5, 12, 1, 'Two puffs morning and evening', '2026-11-03', NULL),
(7, 6, 3, 1, 'Use during attacks', '2026-03-15', '2026-04-15'),
(8, 7, 11, 20, 'One tablet every 6 hours if needed', '2026-02-08', '2026-02-13'),
(9, 8, 5, 30, 'Take every morning', '2026-09-14', NULL),
(10, 9, 7, 21, 'After meals for 7 days', '2025-05-30', '2025-06-06'),
(11, 10, 10, 6, 'At onset of migraine', '2026-04-11', NULL),
(12, 11, 9, 14, 'Before breakfast', '2026-10-05', '2026-10-19'),
(13, 12, 1, 30, 'One tablet daily', '2026-01-22', NULL),
(14, 12, 4, 30, 'Take at night', '2026-01-22', NULL),
(15, 13, 5, 30, 'Every morning', '2026-07-19', NULL),
(16, 14, 1, 30, 'One tablet daily', '2026-10-28', NULL),
(17, 15, 8, 3, 'Finish the full course', '2026-08-09', '2026-08-12'),
(18, 16, 11, 20, 'As needed for pain', '2026-12-01', '2026-12-06'),
(19, 17, 2, 60, 'With food twice daily', '2026-03-03', NULL),
(20, 18, 6, 1, 'Inject once daily', '2026-09-21', NULL),
(21, 19, 9, 14, 'Before breakfast', '2026-06-17', '2026-07-01'),
(22, 20, 12, 1, 'Twice daily', '2026-05-06', NULL),
(23, 21, 3, 1, 'When needed', '2026-11-18', NULL);

INSERT INTO LabResults VALUES
(1, 1, 'Cholesterol', '2026-01-10', '220 mg/dL', 'High'),
(2, 2, 'HbA1c', '2026-06-02', '8.1 %', 'Above normal'),
(3, 3, 'Cholesterol', '2026-11-01', '185 mg/dL', 'Improved'),
(4, 5, 'Spirometry', '2026-11-03', 'FEV1 70%', 'Mild obstruction'),
(5, 8, 'Blood pressure', '2026-09-14', '150/95 mmHg', 'High'),
(6, 10, 'MRI brain', '2026-04-12', 'Normal', 'No abnormality'),
(7, 12, 'ECG', '2026-01-22', 'ST changes', 'Abnormal'),
(8, 14, 'Troponin', '2026-10-28', '2.4 ng/mL', 'High'),
(9, 16, 'Wrist X-ray', '2026-12-01', 'Distal radius fracture', 'Cast needed'),
(10, 17, 'HbA1c', '2026-03-03', '9.2 %', 'High'),
(11, 18, 'HbA1c', '2026-09-21', '7.4 %', 'Improved'),
(12, 19, 'Abdominal ultrasound', '2026-06-17', 'Normal', 'No findings'),
(13, 20, 'Spirometry', '2026-05-06', 'FEV1 65%', 'Moderate obstruction'),
(14, 9, 'Knee X-ray', '2025-05-30', 'Joint space narrowing', 'Mild arthritis');

INSERT INTO Procedures VALUES
(1, 1, 'Angiography', '2026-01-12', 'Successful'),
(2, 14, 'Coronary stent placement', '2026-10-29', 'Successful'),
(3, 16, 'Wrist cast application', '2026-12-01', 'Successful'),
(4, 11, 'Upper endoscopy', '2026-10-06', 'Mild gastritis found'),
(5, 9, 'Knee joint injection', '2025-06-02', 'Pain relief');

-- ---------------- Views ----------------

-- Insurance status of every patient: Insured, Expired or Not insured
CREATE VIEW PatientInsuranceView AS
SELECT p.PatientID, p.Name AS PatientName, i.Company, i.PolicyNumber, i.CoverageClass, i.EndDate,
       CASE WHEN i.InsuranceID IS NULL THEN 'Not insured'
            WHEN i.EndDate >= CURDATE() THEN 'Insured'
            ELSE 'Expired' END AS InsuranceStatus
FROM Patient p
LEFT JOIN Insurance i ON p.PatientID = i.PatientID;

-- Full history: every visit with its hospital, diagnosis, doctor and medicine
CREATE VIEW PatientHistoryView AS
SELECT p.PatientID, p.Name AS PatientName, h.Name AS Hospital, v.VisitDate, v.Reason,
       d.Description AS Diagnosis, doc.Name AS Doctor, t.Name AS Medicine, t.Dosage
FROM Patient p
JOIN Visit v               ON p.PatientID = v.PatientID
JOIN Hospital h            ON v.HospitalID = h.HospitalID
LEFT JOIN Diagnosis d      ON v.VisitID = d.VisitID
LEFT JOIN Doctor doc       ON d.DoctorID = doc.DoctorID
LEFT JOIN Prescription pr  ON d.DiagnosisID = pr.DiagnosisID
LEFT JOIN Treatments t     ON pr.TreatmentID = t.TreatmentID;

-- Medicines each patient takes now (no end date, or end date not passed yet)
CREATE VIEW CurrentMedicationsView AS
SELECT p.PatientID, p.Name AS PatientName, t.Name AS Medicine, t.Dosage, t.Frequency,
       d.Description AS ForDiagnosis, pr.StartDate, pr.EndDate
FROM Prescription pr
JOIN Treatments t ON pr.TreatmentID = t.TreatmentID
JOIN Diagnosis d  ON pr.DiagnosisID = d.DiagnosisID
JOIN Visit v      ON d.VisitID = v.VisitID
JOIN Patient p    ON v.PatientID = p.PatientID
WHERE pr.EndDate IS NULL OR pr.EndDate >= CURDATE();

-- Hospitals each patient has visited, with number of visits and last visit
CREATE VIEW PatientHospitalsView AS
SELECT p.PatientID, p.Name AS PatientName, h.Name AS Hospital, h.City,
       COUNT(v.VisitID) AS Visits, MAX(v.VisitDate) AS LastVisit
FROM Patient p
JOIN Visit v    ON p.PatientID = v.PatientID
JOIN Hospital h ON v.HospitalID = h.HospitalID
GROUP BY p.PatientID, p.Name, h.HospitalID, h.Name, h.City;

-- =====================================================
-- INSURANCE TEST  (run each query alone: select it, then press Run)
-- Insurance status is one of: Insured / Expired / Not insured
-- Try patient IDs:  1 = insured,  3 = not insured,  4 = expired
-- =====================================================

-- Test 1) Does this patient have insurance? (change the ID)
SELECT PatientName, InsuranceStatus, Company, PolicyNumber, CoverageClass, EndDate
FROM PatientInsuranceView
WHERE PatientID = 1;

-- Test 2) Same check by name (change the name)
SELECT PatientName, InsuranceStatus, Company, PolicyNumber, CoverageClass, EndDate
FROM PatientInsuranceView
WHERE PatientName LIKE '%Ahmed%';

-- Test 3) Patients without valid insurance (not insured or expired)
SELECT PatientName, InsuranceStatus
FROM PatientInsuranceView
WHERE InsuranceStatus <> 'Insured';

-- Test 4) How many patients in each insurance status
SELECT InsuranceStatus, COUNT(*) AS Patients
FROM PatientInsuranceView
GROUP BY InsuranceStatus;

-- ---------------- Other queries (run one at a time) ----------------

-- 1) Which hospitals did Ahmed visit?
SELECT * FROM PatientHospitalsView WHERE PatientID = 1;

-- 2) What medicines does Ahmed take now?
SELECT * FROM CurrentMedicationsView WHERE PatientID = 1;

-- 3) Full medical history of Ahmed, newest first
SELECT * FROM PatientHistoryView WHERE PatientID = 1 ORDER BY VisitDate DESC;

-- 4) Blood type, allergies and chronic conditions of all patients
SELECT p.Name, m.BloodType, m.Allergies, m.ChronicConditions
FROM Patient p
JOIN MedicalRecord m ON p.PatientID = m.PatientID;

-- 5) Patients who visited more than two hospitals
SELECT PatientName, COUNT(*) AS HospitalsVisited
FROM PatientHospitalsView
GROUP BY PatientID, PatientName
HAVING COUNT(*) > 2;

-- 6) Lab results of Khalid
SELECT v.VisitDate, h.Name AS Hospital, l.TestName, l.Results, l.Notes
FROM LabResults l
JOIN Visit v    ON l.VisitID = v.VisitID
JOIN Hospital h ON v.HospitalID = h.HospitalID
WHERE v.PatientID = 5;

-- 7) Number of diagnoses made by each doctor
SELECT doc.Name, COUNT(d.DiagnosisID) AS TotalDiagnoses
FROM Doctor doc
LEFT JOIN Diagnosis d ON doc.DoctorID = d.DoctorID
GROUP BY doc.DoctorID, doc.Name;

-- =====================================================
-- FINAL TEST: insurance result for every patient
-- (this is the last query, so it shows when the whole file runs)
-- =====================================================
SELECT PatientName, InsuranceStatus,
       CASE InsuranceStatus
            WHEN 'Insured' THEN CONCAT('Has insurance - ', Company, ' (valid until ', EndDate, ')')
            WHEN 'Expired' THEN CONCAT('Insurance expired on ', EndDate, ' - ', Company)
            ELSE 'No insurance'
       END AS Result
FROM PatientInsuranceView
ORDER BY PatientID;
