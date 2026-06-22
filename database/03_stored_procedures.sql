USE ShifaMedicalCentre;
GO

CREATE OR ALTER PROCEDURE sp_generate_episode_bill
    @admission_id INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        p.full_name,
        p.cnic,
        a.admitted_on,
        d.department_name,
        s.service_code,
        s.service_name,
        bi.quantity,
        bi.charged_amount,
        COALESCE(tr.tariff_amount, s.standard_rate) AS insurance_rate,
        bi.charged_amount - COALESCE(tr.tariff_amount * bi.quantity, bi.charged_amount) AS patient_copay,
        bi.posted_by,
        bi.posted_at
    FROM admissions a
    JOIN patients p           ON a.patient_id     = p.patient_id
    JOIN department_stays ds  ON ds.admission_id  = a.admission_id
    JOIN departments d        ON ds.department_id = d.department_id
    JOIN billing_items bi     ON bi.stay_id       = ds.stay_id
    JOIN services s           ON bi.service_id    = s.service_id
    LEFT JOIN pre_authorizations pa ON pa.admission_id = a.admission_id
    LEFT JOIN tariff_rates tr ON tr.panel_id    = pa.panel_id
                             AND tr.service_id  = bi.service_id
                             AND bi.posted_at BETWEEN tr.effective_from
                             AND COALESCE(tr.effective_to, '9999-12-31')
    WHERE a.admission_id = @admission_id
    ORDER BY bi.posted_at;

    -- Summary totals
    SELECT
        SUM(bi.charged_amount) AS total_charged,
        SUM(COALESCE(tr.tariff_amount * bi.quantity, 0)) AS insurance_covers,
        SUM(bi.charged_amount) - SUM(COALESCE(tr.tariff_amount * bi.quantity, 0)) AS patient_pays
    FROM admissions a
    JOIN department_stays ds  ON ds.admission_id = a.admission_id
    JOIN billing_items bi     ON bi.stay_id      = ds.stay_id
    LEFT JOIN pre_authorizations pa ON pa.admission_id = a.admission_id
    LEFT JOIN tariff_rates tr ON tr.panel_id   = pa.panel_id
                             AND tr.service_id  = bi.service_id
    WHERE a.admission_id = @admission_id;
END;
GO

-- Test it:
EXEC sp_generate_episode_bill @admission_id = 1;