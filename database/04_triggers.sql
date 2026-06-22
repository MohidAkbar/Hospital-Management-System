USE ShifaMedicalCentre;
GO

CREATE OR ALTER TRIGGER trg_billing_audit
ON billing_items
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log INSERTs
    IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO billing_audit_log (table_name, record_id, changed_by, old_value, new_value)
        SELECT
            'billing_items',
            i.item_id,
            i.posted_by,
            NULL,
            CONCAT('stay_id:', i.stay_id,
                   ' | service_id:', i.service_id,
                   ' | qty:', i.quantity,
                   ' | amount:', i.charged_amount)
        FROM inserted i;
    END

    -- Log UPDATEs
    IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO billing_audit_log (table_name, record_id, changed_by, old_value, new_value)
        SELECT
            'billing_items',
            i.item_id,
            i.posted_by,
            CONCAT('stay_id:', d.stay_id,
                   ' | amount:', d.charged_amount),
            CONCAT('stay_id:', i.stay_id,
                   ' | amount:', i.charged_amount)
        FROM inserted i
        JOIN deleted d ON i.item_id = d.item_id;
    END
END;
GO

-- Test trigger by inserting a new billing item:
INSERT INTO billing_items (stay_id, service_id, quantity, charged_amount, posted_by)
VALUES (3, 1, 1, 1500.00, 'Nurse_Test');

-- Check if audit log captured it:
SELECT * FROM billing_audit_log;