# Project Documentation – Hospital Information System

## 1. Introduction

This project is a database design for a hospital. It keeps the medical history of each patient (visits, diagnoses, medicines, lab tests and procedures) so that doctors can find it quickly.

## 2. Requirements

**Functional requirements**

- Register patients and keep a medical record for each one.
- Record every visit with date, time and reason.
- Record diagnoses (ICD code, status) made by a doctor during a visit.
- Prescribe treatments for a diagnosis.
- Record lab results and procedures for a visit.
- Show the full history of any patient.

**Non-functional requirements**

- No duplicated data (each fact is stored once).
- Data integrity through primary and foreign keys.
- Simple to use from a web browser.

## 3. Database Development Lifecycle

1. Requirements analysis
2. Conceptual design (ER diagram)
3. Logical design (tables and keys)
4. Normalization
5. Physical implementation (MySQL)
6. SQL queries and views
7. Website (front end)

## 4. Data Dictionary

**Patient:** PatientID (PK), Name, DOB, Gender, Address, Phone

**MedicalRecord:** RecordID (PK), PatientID (FK), Allergies, BloodType, ChronicConditions

**Doctor:** DoctorID (PK), Name, Specialization, Department

**Visit:** VisitID (PK), PatientID (FK), VisitDate, VisitTime, Reason

**Diagnosis:** DiagnosisID (PK), VisitID (FK), DoctorID (FK), ICDCode, Description, Status

**Treatments:** TreatmentID (PK), Name, Dosage, Frequency, Duration, Notes

**Prescription:** PrescriptionID (PK), DiagnosisID (FK), TreatmentID (FK), Quantity, Instructions

**LabResults:** LabResultID (PK), VisitID (FK), TestName, TestDate, Results, Notes

**Procedures:** ProcedureID (PK), VisitID (FK), ProcedureName, ProcedureDate, Outcome

## 5. Relationships

| Parent | Child | Type |
|---|---|---|
| Patient | MedicalRecord | 1:N |
| Patient | Visit | 1:N |
| Visit | Diagnosis | 1:N |
| Doctor | Diagnosis | 1:N |
| Diagnosis | Prescription | 1:N |
| Treatments | Prescription | 1:N |
| Visit | LabResults | 1:N |
| Visit | Procedures | 1:N |

Diagnosis and Treatments have a many-to-many (M:N) relationship through Prescription.

## 6. Design Notes

- The original ER diagram showed the Lab Results table twice and the Status attribute twice in Diagnosis. In the implementation each appears once.
- `DoctorID` was added to Diagnosis to link the doctor who made the diagnosis.
- The table `Procedures` is named in the plural because `Procedure` is a reserved word in SQL.

## 7. Views

- **PatientHistoryView:** patient, visit, diagnosis, doctor and medicine in one result.
- **ActiveDiagnosesView:** diagnoses whose status is Active or Under treatment.

## 8. Website

The website (`index.html`) is a single file that runs in the browser.

- Login with three roles: Admin, Doctor, Receptionist.
- Dashboard with statistics and recent visits.
- Patient History page with a print button.
- A page for each table with search, add, edit and delete.

Data is stored in the browser (localStorage), so it is not shared between devices. A shared database would need a server (for example PHP or Node.js with MySQL).

## 9. Future Improvements

- Separate ICD codes into their own table (full 3NF).
- Connect the website to a real MySQL server.
- Add appointments, billing and user management tables.
