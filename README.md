# 🏥 Hospital Information System (HIS) – Patient Medical History

A relational database project developed with **MySQL** to manage patients, medical records, visits, diagnoses, prescriptions, lab results and procedures, with a simple website to browse the data.

![Status](https://img.shields.io/badge/Status-Completed-brightgreen) ![Database](https://img.shields.io/badge/Database-MySQL-blue) ![Normalization](https://img.shields.io/badge/Normalization-3NF-orange)

🔗 **Live demo:** https://abu34ab.github.io/Hospital-dp/

---

## 1. Project Overview

The Hospital Information System (HIS) stores the complete medical history of every patient in one organized place. The system manages patients, medical records, doctors, visits, diagnoses, treatments, prescriptions, lab results and procedures.

With one query (or one click on the website), a doctor can see the full history of any patient: visits, diagnoses, medicines, lab tests and operations.

## 2. Key Features

- Patient and medical record management (blood type, allergies, chronic conditions)
- Visit tracking with date, time and reason
- Diagnosis with ICD code, status and the responsible doctor
- Prescriptions linking diagnoses with treatments (many-to-many)
- Lab results and medical procedures per visit
- Views for patient history and active diagnoses
- Website with login, roles (Admin, Doctor, Receptionist), search and add / edit / delete

## 3. Database Design

The database contains **9 tables**:

| No. | Table Name | Description |
|---|---|---|
| 1 | Patient | Personal data of patients |
| 2 | MedicalRecord | Allergies, blood type, chronic conditions |
| 3 | Doctor | Name, specialization, department |
| 4 | Visit | Date, time and reason of each visit |
| 5 | Diagnosis | ICD code, description, status |
| 6 | Treatments | Medicines, dosage, frequency, duration |
| 7 | Prescription | Links Diagnosis with Treatments |
| 8 | LabResults | Lab tests and their results |
| 9 | Procedures | Operations and procedures done in a visit |

## 4. Entity Relationship Diagram (ERD)

![ERD](Hospital_ER.jpeg)

### Table Relationships

| Parent Table | Child Table | Relationship | Foreign Key |
|---|---|---|---|
| Patient | MedicalRecord | One-to-Many (1:N) | PatientID |
| Patient | Visit | One-to-Many (1:N) | PatientID |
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
- **3NF:** descriptive data is separated into its own tables (doctors, treatments, patients), so non-key attributes depend only on the key.

Note: `Description` in Diagnosis depends on `ICDCode`. It is kept in the same table for simplicity, and can be moved to a separate ICD table in a future version.

## 6. SQL Queries and Database Operations

```sql
SELECT * FROM PatientHistoryView WHERE PatientID = 1 ORDER BY VisitDate;
SELECT * FROM ActiveDiagnosesView;
```

More queries (blood type and allergies, lab results, visits per patient, diagnoses per doctor) are in `database/Hospital_Database.sql`.

## 7. Use Case Overview

- **Admin:** full access to all tables.
- **Doctor:** adds diagnoses, prescriptions, lab results, procedures and treatments, and reads patient history.
- **Receptionist:** registers patients, medical records and visits.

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

**Project:** Hospital Information System – Patient Medical History

**Purpose:** Academic Database Project
