USE ShifaMedicalCentre;
GO

-- Q1: All active patients with their department
SELECT p.full_name, d.department_name, a.admitted_on
FROM admissions a
JOIN patients p          ON a.patient_id     = p.patient_id
JOIN department_stays ds ON ds.admission_id  = a.admission_id
JOIN departments d       ON ds.department_id = d.department_id
WHERE a.episode_status = 'Active' 
AND ds.end_datetime IS NULL;

-- Q2: Total bill for each patient
SELECT p.full_name, SUM(bi.charged_amount) AS total_bill
FROM patients p
JOIN admissions a          ON a.patient_id    = p.patient_id
JOIN department_stays ds   ON ds.admission_id = a.admission_id
JOIN billing_items bi      ON bi.stay_id      = ds.stay_id
GROUP BY p.full_name;

-- Q3: All patients and their blood group
SELECT full_name, blood_group, contact
FROM patients;

-- Q4: Which department has the most patients
SELECT d.department_name, COUNT(*) AS total_patients
FROM department_stays ds
JOIN departments d ON ds.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_patients DESC;

-- Q5: Most expensive services used
SELECT s.service_name, bi.charged_amount
FROM billing_items bi
JOIN services s ON bi.service_id = s.service_id
ORDER BY bi.charged_amount DESC;

-- Q6: Patients currently in ICU
SELECT p.full_name, ds.start_datetime
FROM department_stays ds
JOIN departments d ON ds.department_id = d.department_id
JOIN admissions a  ON ds.admission_id  = a.admission_id
JOIN patients p    ON a.patient_id     = p.patient_id
WHERE d.ward_code = 'ICU1' 
AND ds.end_datetime IS NULL;

-- Q7: Search patient by CNIC
SELECT p.full_name, p.cnic, a.admitted_on, a.episode_status
FROM patients p
JOIN admissions a ON a.patient_id = p.patient_id
WHERE p.cnic = '3520112345671';

-- Q8: All discharged patients
SELECT p.full_name, a.admitted_on, a.discharge_date
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.episode_status = 'Discharged';

-- Q9: Insurance panel and their authorized limits
SELECT p.full_name, ip.panel_name, pa.authorized_limit, pa.status
FROM pre_authorizations pa
JOIN admissions a      ON pa.admission_id = a.admission_id
JOIN patients p        ON a.patient_id    = p.patient_id
JOIN insurance_panels ip ON pa.panel_id  = ip.panel_id;

-- Q10: All audit log records
SELECT * FROM billing_audit_log 
ORDER BY changed_at DESC;