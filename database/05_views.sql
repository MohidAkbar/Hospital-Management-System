USE ShifaMedicalCentre;
GO

CREATE OR ALTER VIEW vw_patient_episode_summary AS
SELECT
    p.full_name,
    p.cnic,
    a.admission_id,
    a.admitted_on,
    a.episode_status,
    d.department_name,
    SUM(bi.charged_amount) AS total_charged
FROM patients p
JOIN admissions a          ON a.patient_id     = p.patient_id
JOIN department_stays ds   ON ds.admission_id  = a.admission_id
JOIN departments d         ON ds.department_id = d.department_id
LEFT JOIN billing_items bi ON bi.stay_id       = ds.stay_id
GROUP BY
    p.full_name, p.cnic,
    a.admission_id, a.admitted_on, a.episode_status,
    d.department_name;
GO

-- Test it:
SELECT * FROM vw_patient_episode_summary;