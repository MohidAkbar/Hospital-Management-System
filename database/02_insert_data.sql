USE ShifaMedicalCentre;
GO

-- Departments
INSERT INTO departments (department_name, ward_code) VALUES
('Cardiology',   'CARD'),
('ICU',          'ICU1'),
('Orthopedics',  'ORTH'),
('Oncology',     'ONCO'),
('Pediatrics',   'PEDI'),
('General Ward', 'GEN1');

-- Patients
INSERT INTO patients (cnic, full_name, dob, contact, blood_group) VALUES
('3520112345671', 'Ahmed Raza',   '1980-05-15', '03001234567', 'A+'),
('3520198765432', 'Fatima Malik', '1995-08-22', '03009876543', 'B+'),
('3520155544433', 'Usman Tariq',  '1970-11-30', '03005554443', 'O-');

-- Services
INSERT INTO services (service_code, service_name, standard_rate) VALUES
('ECG001', 'ECG Test',           1500.00),
('ICU001', 'ICU Daily Charge',  15000.00),
('MED001', 'Consultation Fee',   2000.00),
('LAB001', 'Blood Panel Test',   3500.00),
('XRY001', 'X-Ray Chest',        2500.00),
('OPR001', 'Operation Theatre', 50000.00);

-- Insurance Panels
INSERT INTO insurance_panels (panel_name, contact_person) VALUES
('Jubilee Insurance', 'Ali Hassan'),
('EFU Health',        'Sara Qureshi'),
('State Life',        'Kamran Baig');

-- Tariff Rates
INSERT INTO tariff_rates (panel_id, service_id, tariff_amount, effective_from) VALUES
(1, 1,  1200.00, '2024-01-01'),
(1, 2, 12000.00, '2024-01-01'),
(1, 3,  1800.00, '2024-01-01'),
(2, 1,  1100.00, '2024-01-01'),
(2, 2, 11000.00, '2024-01-01'),
(3, 4,  3000.00, '2024-01-01');

-- Admissions
INSERT INTO admissions (patient_id, admitted_on, episode_status) VALUES
(1, '2025-01-10', 'Active'),
(2, '2025-01-20', 'Discharged'),
(3, '2025-02-01', 'Active');

-- Department Stays
INSERT INTO department_stays (admission_id, department_id, start_datetime, end_datetime) VALUES
(1, 1, '2025-01-10 09:00', '2025-01-12 14:00'),
(1, 2, '2025-01-12 14:30', '2025-01-15 10:00'),
(1, 6, '2025-01-15 10:30', NULL),
(2, 3, '2025-01-20 11:00', '2025-01-25 12:00'),
(3, 4, '2025-02-01 08:00', NULL);

-- Pre Authorizations
INSERT INTO pre_authorizations (admission_id, panel_id, authorized_limit, status) VALUES
(1, 1, 50000.00, 'Approved'),
(2, 2, 60000.00, 'Approved'),
(3, 3, 40000.00, 'Approved');

-- Billing Items
INSERT INTO billing_items (stay_id, service_id, quantity, charged_amount, posted_by) VALUES
(1, 1, 1,  1500.00, 'Nurse_Ayesha'),
(1, 3, 2,  4000.00, 'Nurse_Ayesha'),
(2, 2, 3, 45000.00, 'Nurse_Zara'),
(3, 5, 1,  2500.00, 'Nurse_Ayesha'),
(4, 6, 1, 50000.00, 'Nurse_Hina'),
(5, 4, 2,  7000.00, 'Nurse_Zara');
GO