CREATE DATABASE ShifaMedicalCentre;
GO
USE ShifaMedicalCentre;
GO

CREATE TABLE patients (
    patient_id  INT IDENTITY(1,1) PRIMARY KEY,
    cnic        VARCHAR(15)  NOT NULL UNIQUE,
    full_name   VARCHAR(100) NOT NULL,
    dob         DATE         NOT NULL,
    contact     VARCHAR(15),
    blood_group VARCHAR(5)
);

CREATE TABLE departments (
    department_id   INT IDENTITY(1,1) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    ward_code       VARCHAR(10)  NOT NULL UNIQUE
);

CREATE TABLE admissions (
    admission_id   INT IDENTITY(1,1) PRIMARY KEY,
    patient_id     INT         NOT NULL,
    admitted_on    DATETIME    NOT NULL DEFAULT GETDATE(),
    discharge_date DATETIME    NULL,
    episode_status VARCHAR(20) NOT NULL DEFAULT 'Active'
        CHECK (episode_status IN ('Active','Discharged','Transferred')),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

CREATE TABLE department_stays (
    stay_id        INT IDENTITY(1,1) PRIMARY KEY,
    admission_id   INT      NOT NULL,
    department_id  INT      NOT NULL,
    start_datetime DATETIME NOT NULL DEFAULT GETDATE(),
    end_datetime   DATETIME NULL,
    FOREIGN KEY (admission_id)  REFERENCES admissions(admission_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE services (
    service_id    INT IDENTITY(1,1) PRIMARY KEY,
    service_code  VARCHAR(20)   NOT NULL UNIQUE,
    service_name  VARCHAR(100)  NOT NULL,
    standard_rate DECIMAL(10,2) NOT NULL
);

CREATE TABLE billing_items (
    item_id        INT IDENTITY(1,1) PRIMARY KEY,
    stay_id        INT           NOT NULL,
    service_id     INT           NOT NULL,
    quantity       INT           NOT NULL DEFAULT 1,
    charged_amount DECIMAL(10,2) NOT NULL,
    posted_by      VARCHAR(50)   NOT NULL,
    posted_at      DATETIME      NOT NULL DEFAULT GETDATE(),
    FOREIGN KEY (stay_id)    REFERENCES department_stays(stay_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

CREATE TABLE insurance_panels (
    panel_id       INT IDENTITY(1,1) PRIMARY KEY,
    panel_name     VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100)
);

CREATE TABLE tariff_rates (
    tariff_id      INT IDENTITY(1,1) PRIMARY KEY,
    panel_id       INT           NOT NULL,
    service_id     INT           NOT NULL,
    tariff_amount  DECIMAL(10,2) NOT NULL,
    effective_from DATE          NOT NULL,
    effective_to   DATE          NULL,
    FOREIGN KEY (panel_id)   REFERENCES insurance_panels(panel_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

CREATE TABLE pre_authorizations (
    auth_id          INT IDENTITY(1,1) PRIMARY KEY,
    admission_id     INT           NOT NULL,
    panel_id         INT           NOT NULL,
    authorized_limit DECIMAL(10,2) NOT NULL,
    status           VARCHAR(20)   NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending','Approved','Breached','Resolved')),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id),
    FOREIGN KEY (panel_id)     REFERENCES insurance_panels(panel_id)
);

CREATE TABLE billing_audit_log (
    log_id     INT IDENTITY(1,1) PRIMARY KEY,
    table_name VARCHAR(50)   NOT NULL,
    record_id  INT           NOT NULL,
    changed_by VARCHAR(50)   NOT NULL,
    changed_at DATETIME      NOT NULL DEFAULT GETDATE(),
    old_value  NVARCHAR(MAX) NULL,
    new_value  NVARCHAR(MAX) NULL
);