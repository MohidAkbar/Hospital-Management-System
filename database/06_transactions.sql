USE ShifaMedicalCentre;
GO

CREATE OR ALTER PROCEDURE sp_discharge_patient
    @admission_id INT,
    @discharged_by VARCHAR(50)
AS
BEGIN
    BEGIN TRANSACTION;

    BEGIN TRY
        -- Close open department stay
        UPDATE department_stays
        SET end_datetime = GETDATE()
        WHERE admission_id = @admission_id
          AND end_datetime IS NULL;

        -- Mark admission as discharged
        UPDATE admissions
        SET discharge_date = GETDATE(),
            episode_status = 'Discharged'
        WHERE admission_id = @admission_id;

        COMMIT TRANSACTION;
        PRINT 'Patient discharged successfully!';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Something went wrong. Changes cancelled.';
    END CATCH
END;
GO

-- Test it:
EXEC sp_discharge_patient @admission_id = 3, @discharged_by = 'Admin';

-- Check result:
SELECT admission_id, episode_status, discharge_date 
FROM admissions 
WHERE admission_id = 3;