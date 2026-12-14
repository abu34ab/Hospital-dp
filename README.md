# 🏥 Hospital Information System (HIS) – Patient Medical History and Insurance Status

A relational database project developed with **MySQL** to manage patients, medical insurance, medical records, hospital visits, diagnoses, prescriptions, lab results and procedures, with a simple website to browse the data.

![Status](https://img.shields.io/badge/Status-Completed-brightgreen) ![Database](https://img.shields.io/badge/Database-MySQL-blue) ![Normalization](https://img.shields.io/badge/Normalization-3NF-orange)

🔗 **Live demo:** https://abu34ab.github.io/Hospital-dp/

---

## 1. Project Overview

### The problem

Hospital staff often cannot tell quickly whether a patient has medical insurance, and the patient history from other hospitals is hard to see.

### The solution

The Hospital Information System (HIS) keeps each patient's complete record in one place: insurance status, visits to other hospitals, current medicines, diagnoses, lab tests and procedures. With one query (or one click on the website), a doctor can see the full history of any patient.

## 2. Key Features

- **Insurance check:** shows if the patient is Insured, Expired or Not insured, with company, policy number and expiry date
- Patient and medical record management (blood type, allergies, chronic conditions)
- Visits to different hospitals with date, time and reason
- Diagnosis with ICD code, status and the responsible doctor
- Prescriptions with start and end dates, so the current medicines are known
- Lab results and medical procedures for each visit
- Views for insurance status, patient history, current medicines and hospitals visited
- Website with login, roles (Admin, Doctor, Receptionist), search and add / edit / delete

## 3. Database Design

The database contains **11 tables**:

| No. | Table Name | Description |
|---|---|---|
| 1 | Hospital | Hospitals the patients visited |
| 2 | Patient | Personal data of patients |
| 3 | MedicalRecord | Allergies, blood type, chronic conditions |
| 4 | Insurance | Insurance company, policy number, coverage class, start and end date |
| 5 | Doctor | Name, specialization, department |
| 6 | Visit | Date, time, reason and hospital of each visit |
| 7 | Diagnosis | ICD code, description, status |
| 8 | Treatments | Medicines, dosage, frequency, duration |
| 9 | Prescription | Links Diagnosis with Treatments, with start and end dates |
| 10 | LabResults | Lab tests and their results |
| 11 | Procedures | Operations and procedures done in a visit |

## 4. Entity Relationship Diagram (ERD)

![ERD](Hospital_ER.jpeg)

### How to read the diagram

The numbers on the explained version show the reading order:

![ERD explained](Hospital_ER_explained.jpeg)

1. **Patient:** the starting point of the system.
2. **MedicalRecord:** allergies, blood type and chronic conditions of the patient.
3. **Insurance:** the insurance policy of the patient, which tells if the patient is covered.
4. **Visit:** each time the patient comes to a hospital. Most tables connect to it.
5. **Hospital:** where the visit happened.
6. **Diagnosis:** what the doctor found in the visit.
7. **Doctor:** who made the diagnosis.
8. **Prescription:** connects a diagnosis with its medicines.
9. **Treatments:** the medicines themselves.
10. **LabResults:** lab tests of the visit.
11. **Procedures:** operations and procedures of the visit.

### Table Relationships

| Parent Table | Child Table | Relationship | Foreign Key |
|---|---|---|---|
| Patient | MedicalRecord | One-to-Many (1:N) | PatientID |
| Patient | Insurance | One-to-Many (1:N) | PatientID |
| Patient | Visit | One-to-Many (1:N) | PatientID |
| Hospital | Visit | One-to-Many (1:N) | HospitalID |
| Visit | Diagnosis | One-to-Many (1:N) | VisitID |
| Doctor | Diagnosis | One-to-Many (1:N) | DoctorID |
| Diagnosis | Prescription | One-to-Many (1:N) | DiagnosisID |
| Treatments | Prescription | One-to-Many (1:N) | TreatmentID |
| Visit | LabResults | One-to-Many (1:N) | VisitID |
| Visit | Procedures | One-to-Many (1:N) | VisitID |

Prescription connects Diagnosis and Treatments, so they form a many-to-many (M:N) relationship.

### Referential Integrity

- Primary keys uniquely identify each record.
- Foreign keys connect the related tables.
- Referential integrity prevents invalid references between records.
- A record that is used by another table cannot be deleted.

## 5. Normalization Process

- **1NF:** every column holds a single value and every record is identified by a primary key.
- **2NF:** every table uses a single-column primary key, so there are no partial dependencies.
- **3NF:** descriptive data is separated into its own tables (hospitals, doctors, treatments, insurance), so non-key attributes depend only on the key.

Note: `Description` in Diagnosis depends on `ICDCode`. It is kept in the same table for simplicity, and can be moved to a separate ICD table in a future version.

## 6. SQL Views and Queries

```sql
-- Does the patient have insurance?
SELECT * FROM PatientInsuranceView WHERE PatientID = 1;

-- Medicines the patient takes now
SELECT * FROM CurrentMedicationsView WHERE PatientID = 1;

-- Hospitals the patient visited
SELECT * FROM PatientHospitalsView WHERE PatientID = 1;

-- Full medical history
SELECT * FROM PatientHistoryView WHERE PatientID = 1 ORDER BY VisitDate DESC;
```

The SQL file has an **Insurance Test** section at the top of the queries: check one patient by ID or by name, list patients without valid insurance, and count patients per status. The last query in the file shows the insurance result for every patient.

More queries (hospitals visited, lab results, diagnoses per doctor) are in `database/Hospital_Database.sql`.

## 7. Use Case Overview

- **Admin:** full access to all tables.
- **Doctor:** adds diagnoses, prescriptions, lab results, procedures and treatments, and reads patient history.
- **Receptionist:** registers patients, medical records, insurance and visits.

## 8. Technology Stack

| Technology | Purpose |
|---|---|
| MySQL | Relational database management system |
| SQL | Tables, data, views and queries |
| HTML, CSS, JavaScript | Website (single file, no server) |
| GitHub Pages | Hosting the website |
| GitHub | Version control and documentation |

## 9. Repository Structure

```
Hospital-dp/
│
├── database/
│   └── Hospital_Database.sql
│
├── Hospital_ER.jpeg
├── Hospital_ER_explained.jpeg
├── index.html
├── PROJECT_DOCUMENTATION.md
├── README.md
└── LICENSE
```

## 10. How to Run

- **Website:** open the live demo link, or open `index.html` in any browser. Demo accounts: `admin / admin123`, `doctor / doc123`, `reception / rec123`.
- **Database:** copy `database/Hospital_Database.sql` into any MySQL tool (for example [OneCompiler](https://onecompiler.com/mysql)) and press Run.

## 11. Author

**GitHub:** [abu34ab](https://github.com/abu34ab)

**Project:** Hospital Information System – Patient Medical History and Insurance Status

**Purpose:** Academic Database Project
