 
IF OBJECT_ID('FactService', 'U') IS NOT NULL
    DROP TABLE FactService;

 
CREATE TABLE FactService (
    ServiceFactKey INT IDENTITY(1,1) PRIMARY KEY,
    PatientKey INT,
    DoctorKey INT,
    ServiceKey INT,
    InsuranceTypeKey INT,
    DateKey INT,
    ServiceAmount DECIMAL(12,2),
    Discount DECIMAL(12,2),
    PatientAmount DECIMAL(12,2)
);

 
INSERT INTO FactService (
    PatientKey,
    DoctorKey,
    ServiceKey,
    InsuranceTypeKey,
    DateKey,
    ServiceAmount,
    Discount,
    PatientAmount
)
SELECT
    h.PatientPK,
    h.DoctorPK,
    d.ServiceCode,
    h.InsuranceTypeCode,
    CONVERT(INT, FORMAT(h.ReceptionDate,'yyyyMMdd')),
    d.ServiceAmount,
    d.Discount,
    d.PatientAmount
FROM PatientReceptionDetail d
JOIN PatientReceptionHeader h
    ON d.PatientReceptionHeaderPK = h.PatientReceptionHeaderPK;