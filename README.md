# 🏥 Hospital Information System – Patient Medical History

A mini database project that stores the complete medical history of every patient in one organized place, with a simple website to browse it.

🔗 **Live demo:** https://abu34ab.github.io/Hospital-dp/

---

## 📌 Project Overview

The system keeps track of patients, their visits to the hospital, the doctors' diagnoses, prescribed medicines, lab results and medical procedures. With one query, a doctor can see the full history of any patient.

## ✨ Features

- Patient profile with blood type, allergies and chronic conditions
- Visit history sorted by date
- Diagnosis with ICD code, status and the doctor who made it
- Prescriptions linked to treatments (medicine, dosage, instructions)
- Lab results and medical procedures for each visit
- Simple website to browse patient history and database tables

## 🗄️ Database Design

The database has **9 tables**:

| Table | Description |
|---|---|
| Patient | Personal data of the patient |
| MedicalRecord | Allergies, blood type, chronic conditions |
| Doctor | Name, specialization, department |
| Visit | Date, time and reason of each visit |
| Diagnosis | ICD code, description, status |
| Treatments | Medicines, dosage, frequency, duration |
| Prescription | Links Diagnosis with Treatments (M:N) |
| LabResults | Lab tests and their results |
| Procedures | Operations and procedures done in a visit |

### Relationships

- Patient 1 : N MedicalRecord
- Patient 1 : N Visit
- Visit 1 : N Diagnosis
- Doctor 1 : N Diagnosis
- Diagnosis 1 : N Prescription
- Treatments 1 : N Prescription
- Visit 1 : N LabResults
- Visit 1 : N Procedures

## 🛠️ Technologies Used

- **Database:** MySQL
- **Website:** HTML, CSS, JavaScript (single file)
- **Hosting:** GitHub Pages

## 🚀 How to Run

**Website:** open the live demo link above, or open `index.html` in any browser.

**Database:** copy the SQL code into any online MySQL tool such as [OneCompiler](https://onecompiler.com/mysql) and press Run.

## 📁 Files

- `index.html` – the website
- `hospital_online.sql` – tables, sample data and queries
- `README.md` – project description

## 👤 Author

GitHub: [abu34ab](https://github.com/abu34ab)
