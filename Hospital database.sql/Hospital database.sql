-- =====================================================
-- Hospital Information System (HIS) - Patient Medical History
-- Database: MySQL
-- Contents: tables, sample data, views, queries
-- =====================================================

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

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Specialization VARCHAR(100),
    Department VARCHAR(100)
);

CREATE TABLE Visit (
    VisitID INT PRIMARY KEY,
    PatientID INT,
    VisitDate DATE,
    VisitTime TIME,
    Reason VARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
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

INSERT INTO Patient VALUES
(1, 'Ahmed Ali',   '1990-05-12', 'Male',   'Riyadh', '0501111111'),
(2, 'Sara Hassan', '1985-09-30', 'Female', 'Jeddah', '0502222222');

INSERT INTO MedicalRecord VALUES
(1, 1, 'Penicillin', 'O+', 'Diabetes'),
(2, 2, 'None',       'A-', 'Asthma');

INSERT INTO Doctor VALUES
(1, 'Dr. Khalid', 'Cardiology',       'Heart Center'),
(2, 'Dr. Noura',  'Internal Medicine','Clinics'),
(3, 'Dr. Omar',   'Surgery',          'Surgery Dept');

INSERT INTO Visit VALUES
(1, 1, '2026-01-10', '10:30:00', 'Chest pain'),
(2, 1, '2026-06-02', '09:15:00', 'High blood sugar'),
(3, 1, '2026-11-01', '11:00:00', 'Follow-up'),
(4, 2, '2026-11-03', '12:00:00', 'Breathing difficulty');

INSERT INTO Diagnosis VALUES
(1, 1, 1, 'I20.9', 'Angina pectoris',  'Under treatment'),
(2, 2, 2, 'E11.9', 'Type 2 diabetes',  'Active'),
(3, 3, 1, 'I20.9', 'Angina pectoris',  'Improved'),
(4, 4, 2, 'J45.9', 'Asthma',           'Under treatment');

INSERT INTO Treatments VALUES
(1, 'Aspirin',   '81 mg',   'Once daily',  '30 days', 'After meals'),
(2, 'Metformin', '500 mg',  'Twice daily', '90 days', 'With food'),
(3, 'Ventolin',  '2 puffs', 'When needed', '60 days', 'Inhaler');

INSERT INTO Prescription VALUES
(1, 1, 1, 30, 'Take one tablet daily'),
(2, 2, 2, 60, 'Take one tablet morning and evening'),
(3, 3, 1, 30, 'Continue daily'),
(4, 4, 3, 1,  'Use when short of breath');

INSERT INTO LabResults VALUES
(1, 1, 'Cholesterol', '2026-01-10', '220 mg/dL', 'High'),
(2, 2, 'HbA1c',       '2026-06-02', '8.1 %',     'Above normal'),
(3, 4, 'Spirometry',  '2026-11-03', 'FEV1 70%',  'Mild obstruction');

INSERT INTO Procedures VALUES
(1, 1, 'Angiography', '2026-01-12', 'Successful');

-- ---------------- Views ----------------

-- Full medical history of every patient (one row per visit / diagnosis / medicine)
CREATE VIEW PatientHistoryView AS
SELECT p.PatientID, p.Name AS PatientName, v.VisitID, v.VisitDate, v.Reason,
       d.Description AS Diagnosis, doc.Name AS Doctor, t.Name AS Medicine, t.Dosage
FROM Patient p
JOIN Visit v               ON p.PatientID = v.PatientID
LEFT JOIN Diagnosis d      ON v.VisitID = d.VisitID
LEFT JOIN Doctor doc       ON d.DoctorID = doc.DoctorID
LEFT JOIN Prescription pr  ON d.DiagnosisID = pr.DiagnosisID
LEFT JOIN Treatments t     ON pr.TreatmentID = t.TreatmentID;

-- Diagnoses that are still active or under treatment
CREATE VIEW ActiveDiagnosesView AS
SELECT p.Name AS PatientName, d.ICDCode, d.Description, d.Status, doc.Name AS Doctor
FROM Diagnosis d
JOIN Visit v     ON d.VisitID = v.VisitID
JOIN Patient p   ON v.PatientID = p.PatientID
JOIN Doctor doc  ON d.DoctorID = doc.DoctorID
WHERE d.Status IN ('Active', 'Under treatment');

-- ---------------- Queries (run one at a time) ----------------

-- 1) Use the views
SELECT * FROM PatientHistoryView WHERE PatientID = 1 ORDER BY VisitDate;
SELECT * FROM ActiveDiagnosesView;

-- 2) Blood type, allergies and chronic conditions of each patient
SELECT p.Name, m.BloodType, m.Allergies, m.ChronicConditions
FROM Patient p
JOIN MedicalRecord m ON p.PatientID = m.PatientID;

-- 3) Lab results of Ahmed
SELECT p.Name, v.VisitDate, l.TestName, l.Results
FROM LabResults l
JOIN Visit v ON l.VisitID = v.VisitID
JOIN Patient p ON v.PatientID = p.PatientID
WHERE p.PatientID = 1;

-- 4) Number of visits per patient
SELECT p.Name, COUNT(v.VisitID) AS TotalVisits
FROM Patient p
LEFT JOIN Visit v ON p.PatientID = v.PatientID
GROUP BY p.PatientID, p.Name;

-- 5) Number of diagnoses made by each doctor
SELECT doc.Name, COUNT(d.DiagnosisID) AS TotalDiagnoses
FROM Doctor doc
LEFT JOIN Diagnosis d ON doc.DoctorID = d.DoctorID
GROUP BY doc.DoctorID, doc.Name;
