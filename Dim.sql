IF OBJECT_ID('DimPatient','U') IS NOT NULL DROP TABLE DimPatient;
GO
CREATE TABLE DimPatient (
    PatientKey INT IDENTITY(1,1) PRIMARY KEY,
    PatientPK INT NOT NULL,
    NationalCode VARCHAR(50),
    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),
    GenderTypeCode TINYINT,
    Mobile VARCHAR(20)
);
CREATE UNIQUE INDEX IX_DimPatient_PatientPK ON DimPatient(PatientPK);

INSERT INTO DimPatient (PatientPK, NationalCode, FirstName, LastName, GenderTypeCode, Mobile)
SELECT DISTINCT PatientPK, NationalCode, FirstName, LastName, GenderTypeCode, Mobile
FROM Patient;
