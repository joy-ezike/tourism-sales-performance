-- Project: Data in Motion Travel Analytics
-- Purpose: Data Cleaning and Validation

USE TourismAnalytics;



-- Preview the dataset

SELECT TOP 10 *
FROM dbo.Tourism;



-- Create a copy of the original dataset

SELECT *
INTO dbo.Tourism_Cleaned
FROM dbo.Tourism;



-- Identify duplicate customers

SELECT
    CustomerID,
    COUNT(*) AS DuplicateCount
FROM dbo.Tourism_Cleaned
GROUP BY CustomerID
HAVING COUNT(*) > 1;



-- Identify missing values

SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(*) - COUNT(Age) AS MissingAge,
    COUNT(*) - COUNT(MonthlyIncome) AS MissingIncome,
    COUNT(*) - COUNT(DurationOfPitch) AS MissingPitchDuration,
    COUNT(*) - COUNT(NumberOfTrips) AS MissingTrips,
    COUNT(*) - COUNT(NumberOfFollowups) AS MissingFollowups,
    COUNT(*) - COUNT(TypeofContact) AS MissingContact,
    COUNT(*) - COUNT(PreferredPropertyStar) AS MissingPropertyStar,
    COUNT(*) - COUNT(NumberOfChildrenVisiting) AS MissingChildren
FROM dbo.Tourism_Cleaned;



-- Check gender categories

SELECT DISTINCT Gender
FROM dbo.Tourism_Cleaned;



--Check gender inconsistency of columns affected
SELECT
    Gender,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY Gender;



-- Standardize gender categories

UPDATE dbo.Tourism_Cleaned
SET Gender = 'Female'
WHERE Gender = 'Fe Male';



--verify correction
SELECT
    Gender,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY Gender;



-- Check marital status
SELECT DISTINCT MaritalStatus
FROM dbo.Tourism_Cleaned;

-- Check occupation
SELECT DISTINCT Occupation
FROM dbo.Tourism_Cleaned;

-- Check product categories
SELECT DISTINCT ProductPitched
FROM dbo.Tourism_Cleaned;

-- Check contact types
SELECT DISTINCT TypeofContact
FROM dbo.Tourism_Cleaned;

-- Check job designations
SELECT DISTINCT Designation
FROM dbo.Tourism_Cleaned;

--count missing values in tyoes of contratc
SELECT COUNT(*) AS MissingContact
FROM dbo.Tourism_Cleaned
WHERE TypeofContact IS NULL;


--frequency of each category
SELECT
    TypeofContact,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY TypeofContact
ORDER BY CustomerCount DESC;

-- Replace missing contact types with Unknown

UPDATE dbo.Tourism_Cleaned
SET TypeofContact = 'Unknown'
WHERE TypeofContact IS NULL;

--check again
SELECT
    TypeofContact,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY TypeofContact
ORDER BY CustomerCount DESC;


-- Check remaining missing numerical values

SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(*) - COUNT(Age) AS MissingAge,
    COUNT(*) - COUNT(MonthlyIncome) AS MissingIncome,
    COUNT(*) - COUNT(DurationOfPitch) AS MissingPitchDuration,
    COUNT(*) - COUNT(NumberOfTrips) AS MissingTrips,
    COUNT(*) - COUNT(NumberOfFollowups) AS MissingFollowups,
    COUNT(*) - COUNT(PreferredPropertyStar) AS MissingPropertyStar,
    COUNT(*) - COUNT(NumberOfChildrenVisiting) AS MissingChildren
FROM dbo.Tourism_Cleaned;


-- Check numerical ranges

SELECT
    MIN(Age) AS MinimumAge,
    MAX(Age) AS MaximumAge,
    MIN(MonthlyIncome) AS MinimumIncome,
    MAX(MonthlyIncome) AS MaximumIncome,
    MIN(NumberOfTrips) AS MinimumTrips,
    MAX(NumberOfTrips) AS MaximumTrips,
    MIN(PitchSatisfactionScore) AS MinimumScore,
    MAX(PitchSatisfactionScore) AS MaximumScore,
    MIN(PreferredPropertyStar) AS MinimumStar,
    MAX(PreferredPropertyStar) AS MaximumStar
FROM dbo.Tourism_Cleaned;


SELECT
    ProdTaken,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY ProdTaken;


-- Standardize marital status categories

UPDATE dbo.Tourism_Cleaned
SET MaritalStatus = 'Single'
WHERE MaritalStatus = 'Unmarried';


--verify changes of marital status
SELECT
    MaritalStatus,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY MaritalStatus;


SELECT
    MIN(MonthlyIncome) AS MinimumIncome,
    MAX(MonthlyIncome) AS MaximumIncome,
    ROUND(AVG(MonthlyIncome), 2) AS AverageIncome,
    ROUND(STDEV(MonthlyIncome), 2) AS StandardDeviation
FROM dbo.Tourism_Cleaned;

--five highest income
SELECT TOP 5
    CustomerID,
    Age,
    Occupation,
    Designation,
    MonthlyIncome
FROM dbo.Tourism_Cleaned
WHERE MonthlyIncome IS NOT NULL
ORDER BY MonthlyIncome DESC;

--five lowest income
SELECT TOP 5
    CustomerID,
    Age,
    Occupation,
    Designation,
    MonthlyIncome
FROM dbo.Tourism_Cleaned
WHERE MonthlyIncome IS NOT NULL
ORDER BY MonthlyIncome ASC;


SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    COUNT(*) - COUNT(CustomerID) AS MissingCustomerIDs,
    SUM(ProdTaken) AS TotalPurchases,
    ROUND(SUM(ProdTaken) * 100.0 / COUNT(*), 2)
        AS ConversionRate
FROM dbo.Tourism_Cleaned;


SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    COUNT(*) - COUNT(CustomerID) AS MissingCustomerIDs,
    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,
    ROUND(SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*), 2)
        AS ConversionRate
FROM dbo.Tourism_Cleaned;


SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Tourism_Cleaned'
AND COLUMN_NAME = 'ProdTaken';

-- Final dataset validation

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    COUNT(*) - COUNT(CustomerID) AS MissingCustomerIDs,
    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,
    ROUND(SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*), 2)
        AS ConversionRate
FROM dbo.Tourism_Cleaned;
