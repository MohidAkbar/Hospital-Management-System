# 🏥 MOHID Medical Services - Hospital Patient Flow & Billing System

## 📋 Project Overview
A complete hospital management system developed for a 350-bed tertiary-care hospital managing Cardiology, ICU, Orthopedics, Oncology, Pediatrics, and General Ward.

## 🎯 Key Features
- ✅ Patient Registration & Management
- ✅ Admission & Discharge Workflow
- ✅ Department Transfers (Cardiology → ICU → General Ward)
- ✅ Insurance Panel Integration (Jubilee, EFU, State Life)
- ✅ Automated Billing with Insurance Coverage Calculation
- ✅ Audit Trail for All Billing Changes
- ✅ Pre-Authorization Breach Detection

## 🛠️ Technologies
- **Database:** Microsoft SQL Server 2022
- **IDE:** VS Code with mssql extension
- **Frontend:** HTML, CSS, JavaScript
- **Backend:** Node.js (optional)

## 📁 Database Structure (10 Tables)
- patients | departments | admissions | department_stays | services
- billing_items | insurance_panels | tariff_rates | pre_authorizations | billing_audit_log

## 📊 SQL Features Implemented
- Stored Procedures (sp_generate_episode_bill, sp_discharge_patient)
- Triggers (trg_billing_audit for auto-logging)
- Views (vw_patient_episode_summary)
- Transactions with Error Handling
- 10 Complex DQL Queries

## 🚀 How to Run
1. Install SQL Server 2022 Developer Edition
2. Install VS Code + mssql extension
3. Connect VS Code to SQL Server (localhost)
4. Run SQL files in order: 01→02→03→04→05→06→07
5. Open HTML files in browser for frontend

## 👨‍💻 Author
**Mohid Akbar**  
BSCYBSE | Roll No: F2024408170

## 📄 License
Educational Purposes Only