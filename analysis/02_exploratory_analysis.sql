-- Project: Data in Motion Travel Analytics
-- Purpose: Exploratory Data Analysis

USE TourismAnalytics;

-- Question 1: How is the age distribution of our customers?

SELECT
    MIN(Age) AS MinimumAge,
    MAX(Age) AS MaximumAge,
    CAST(AVG(CAST(Age AS FLOAT)) AS DECIMAL(10,2))
        AS AverageAge,
    COUNT(Age) AS KnownAge,
    COUNT(*) - COUNT(Age) AS MissingAge
FROM dbo.Tourism_Cleaned;


SELECT
    CustomerID,
    Age,
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS AgeGroup
FROM dbo.Tourism_Cleaned;


SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS AgeGroup,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END
ORDER BY CustomerCount DESC;

-- Question 1: Age distribution with percentages

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END AS AgeGroup,

    COUNT(*) AS CustomerCount,

    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dbo.Tourism_Cleaned)
        AS DECIMAL(10,2)
    ) AS Percentage

FROM dbo.Tourism_Cleaned

GROUP BY
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age >= 56 THEN '56+'
        ELSE 'Unknown'
    END

ORDER BY CustomerCount DESC;


-- Question 2: Correlation between Monthly Income
-- and Number of Trips

SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(MonthlyIncome) AS KnownIncome,
    COUNT(NumberOfTrips) AS KnownTrips,
    SUM(
        CASE
            WHEN MonthlyIncome IS NOT NULL
            AND NumberOfTrips IS NOT NULL
            THEN 1
            ELSE 0
        END
    ) AS ValidRecords
FROM dbo.Tourism_Cleaned;


SELECT
    CAST(AVG(CAST(MonthlyIncome AS FLOAT))
        AS DECIMAL(18,2)) AS AverageIncome,

    CAST(AVG(CAST(NumberOfTrips AS FLOAT))
        AS DECIMAL(10,2)) AS AverageTrips,

    MIN(NumberOfTrips) AS MinimumTrips,
    MAX(NumberOfTrips) AS MaximumTrips

FROM dbo.Tourism_Cleaned
WHERE MonthlyIncome IS NOT NULL
AND NumberOfTrips IS NOT NULL;


-- Calculate Pearson correlation between income and trips

WITH ValidData AS
(
    SELECT
        CAST(MonthlyIncome AS FLOAT) AS Income,
        CAST(NumberOfTrips AS FLOAT) AS Trips
    FROM dbo.Tourism_Cleaned
    WHERE MonthlyIncome IS NOT NULL
    AND NumberOfTrips IS NOT NULL
)

SELECT
    COUNT(*) AS ValidRecords,

    CAST(
        (
            COUNT(*) * SUM(Income * Trips)
            - SUM(Income) * SUM(Trips)
        )
        /
        NULLIF(
            SQRT(
                (COUNT(*) * SUM(Income * Income)
                - POWER(SUM(Income), 2))
                *
                (COUNT(*) * SUM(Trips * Trips)
                - POWER(SUM(Trips), 2))
            ), 0
        )
        AS DECIMAL(10,4)
    ) AS PearsonCorrelation

FROM ValidData;


-- Question 3: Pitch satisfaction by occupation

SELECT
    Occupation,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY Occupation
ORDER BY CustomerCount DESC;

-- Average pitch satisfaction by occupation

SELECT
    Occupation,
    COUNT(*) AS CustomerCount,
    COUNT(PitchSatisfactionScore) AS ValidRatings,
    CAST(
        AVG(CAST(PitchSatisfactionScore AS FLOAT))
        AS DECIMAL(10,2)
    ) AS AverageSatisfaction
FROM dbo.Tourism_Cleaned
GROUP BY Occupation
ORDER BY AverageSatisfaction DESC;


-- Question 4: Customer segmentation

SELECT
    NumberOfPersonVisiting,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY NumberOfPersonVisiting
ORDER BY NumberOfPersonVisiting;

SELECT
    NumberOfTrips,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY NumberOfTrips
ORDER BY NumberOfTrips;

SELECT
    PreferredPropertyStar,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY PreferredPropertyStar
ORDER BY PreferredPropertyStar;

SELECT
    NumberOfChildrenVisiting,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY NumberOfChildrenVisiting
ORDER BY NumberOfChildrenVisiting;

SELECT
    MaritalStatus,
    COUNT(*) AS CustomerCount
FROM dbo.Tourism_Cleaned
GROUP BY MaritalStatus
ORDER BY CustomerCount DESC;


-- Question 4: Create customer segmentation view

CREATE VIEW

dbo.vw_CustomerSegments AS

SELECT
    *,

    CASE
        WHEN NumberOfChildrenVisiting IS NULL
          OR PreferredPropertyStar IS NULL
        THEN 'Unclassified'

        WHEN NumberOfChildrenVisiting >= 1
          AND PreferredPropertyStar >= 4
        THEN 'Premium Family Travelers'

        WHEN NumberOfChildrenVisiting >= 1
          AND PreferredPropertyStar = 3
        THEN 'Standard Family Travelers'

        WHEN NumberOfChildrenVisiting = 0
          AND NumberOfTrips IS NULL
        THEN 'Unclassified'

        WHEN NumberOfChildrenVisiting = 0
          AND NumberOfTrips >= 5
        THEN 'Frequent Travelers'

        WHEN NumberOfChildrenVisiting = 0
          AND Age IS NULL
        THEN 'Unclassified'

        WHEN NumberOfChildrenVisiting = 0
          AND Age BETWEEN 18 AND 35
        THEN 'Young Adult Travelers'

        WHEN NumberOfChildrenVisiting = 0
          AND PreferredPropertyStar >= 4
        THEN 'Premium Adult Travelers'

        ELSE 'Other Travelers'

    END AS CustomerSegment

FROM dbo.Tourism_Cleaned;


SELECT TOP 20
    CustomerID,
    Age,
    NumberOfChildrenVisiting,
    NumberOfTrips,
    PreferredPropertyStar,
    CustomerSegment
FROM dbo.vw_CustomerSegments;



-- Customer distribution by segment

SELECT
    CustomerSegment,
    COUNT(*) AS CustomerCount,

    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM dbo.vw_CustomerSegments)
        AS DECIMAL(10,2)
    ) AS Percentage

FROM dbo.vw_CustomerSegments
GROUP BY CustomerSegment
ORDER BY CustomerCount DESC;


SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    COUNT(DISTINCT CustomerSegment) AS TotalSegments
FROM dbo.vw_CustomerSegments;

-- Question 5: Conversion rate by customer segment

SELECT
    CustomerSegment,

    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    COUNT(*) - SUM(CAST(ProdTaken AS INT))
        AS NonPurchases,

    CAST(
        SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.vw_CustomerSegments

GROUP BY CustomerSegment

ORDER BY ConversionRate DESC;


-- Compare segment conversion against overall conversion

WITH SegmentPerformance AS
(
    SELECT
        CustomerSegment,
        COUNT(*) AS TotalCustomers,
        SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

        SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*)
            AS ConversionRate

    FROM dbo.vw_CustomerSegments
    GROUP BY CustomerSegment
)

SELECT
    CustomerSegment,
    TotalCustomers,
    TotalPurchases,

    CAST(ConversionRate AS DECIMAL(10,2))
        AS ConversionRate,

    CAST(ConversionRate - 18.82 AS DECIMAL(10,2))
        AS DifferenceFromAverage,

    CASE
        WHEN ConversionRate > 18.82
        THEN 'Above Average'

        WHEN ConversionRate < 18.82
        THEN 'Below Average'

        ELSE 'Equal to Average'
    END AS Performance

FROM SegmentPerformance
ORDER BY ConversionRate DESC;


-- Question 6: Monthly income and product choice

SELECT
    Occupation,
    COUNT(*) AS TotalCustomers,
    COUNT(MonthlyIncome) AS ValidIncomeRecords,

    MIN(MonthlyIncome) AS MinimumIncome,

    CAST(
        AVG(CAST(MonthlyIncome AS FLOAT))
        AS DECIMAL(18,2)
    ) AS AverageIncome,

    MAX(MonthlyIncome) AS MaximumIncome

FROM dbo.Tourism_Cleaned

GROUP BY Occupation

ORDER BY AverageIncome DESC;


-- Calculate income quartiles

SELECT DISTINCT

    PERCENTILE_CONT(0.25)
        WITHIN GROUP (ORDER BY MonthlyIncome)
        OVER () AS Q1,

    PERCENTILE_CONT(0.50)
        WITHIN GROUP (ORDER BY MonthlyIncome)
        OVER () AS MedianIncome,

    PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY MonthlyIncome)
        OVER () AS Q3

FROM dbo.Tourism_Cleaned

WHERE MonthlyIncome IS NOT NULL;


-- Product performance overview

SELECT
    ProductPitched,

    COUNT(*) AS TotalPitches,

    SUM(CAST(ProdTaken AS INT))
        AS TotalPurchases,

    CAST(
        SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.Tourism_Cleaned

GROUP BY ProductPitched

ORDER BY ConversionRate DESC;



SELECT
    IncomeBand,
    COUNT(*) AS CustomerCount,
    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dbo.vw_CustomerAnalysis)
        AS DECIMAL(10,2)
    ) AS Percentage
FROM dbo.vw_CustomerAnalysis
GROUP BY IncomeBand
ORDER BY CustomerCount DESC;


-- Most purchased product by occupation and income

;WITH ProductPerformance AS
(
    SELECT
        Occupation,
        IncomeBand,
        ProductPitched,
        COUNT(*) AS TotalPitches,
        SUM(CAST(ProdTaken AS INT)) AS TotalPurchases
    FROM dbo.vw_CustomerAnalysis
    WHERE IncomeBand <> 'Unknown'
    GROUP BY
        Occupation,
        IncomeBand,
        ProductPitched
),

RankedProducts AS
(
    SELECT
        *,
        DENSE_RANK() OVER
        (
            PARTITION BY Occupation, IncomeBand
            ORDER BY TotalPurchases DESC
        ) AS ProductRank
    FROM ProductPerformance
)

SELECT
    Occupation,
    IncomeBand,
    ProductPitched,
    TotalPitches,
    TotalPurchases,
    CAST(
        TotalPurchases * 100.0 / TotalPitches
        AS DECIMAL(10,2)
    ) AS ConversionRate
FROM RankedProducts
WHERE ProductRank = 1
AND TotalPurchases > 0
ORDER BY Occupation, IncomeBand;



-- Question 6: Product conversion by income and occupation

SELECT
    Occupation,
    ProductPitched,

    CAST(
        AVG(CASE WHEN IncomeBand = 'Low Income'
            THEN CAST(ProdTaken AS FLOAT) END) * 100
        AS DECIMAL(10,2)
    ) AS LowIncome,

    CAST(
        AVG(CASE WHEN IncomeBand = 'Lower Middle Income'
            THEN CAST(ProdTaken AS FLOAT) END) * 100
        AS DECIMAL(10,2)
    ) AS LowerMiddleIncome,

    CAST(
        AVG(CASE WHEN IncomeBand = 'Upper Middle Income'
            THEN CAST(ProdTaken AS FLOAT) END) * 100
        AS DECIMAL(10,2)
    ) AS UpperMiddleIncome,

    CAST(
        AVG(CASE WHEN IncomeBand = 'High Income'
            THEN CAST(ProdTaken AS FLOAT) END) * 100
        AS DECIMAL(10,2)
    ) AS HighIncome

FROM dbo.vw_CustomerAnalysis

WHERE IncomeBand <> 'Unknown'

GROUP BY
    Occupation,
    ProductPitched

ORDER BY
    Occupation,
    ProductPitched;


-- Question 7: Conversion rate by contact type

SELECT
    TypeofContact,

    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    COUNT(*) - SUM(CAST(ProdTaken AS INT))
        AS NonPurchases,

    CAST(
        SUM(CAST(ProdTaken AS INT)) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.Tourism_Cleaned

WHERE TypeofContact IN ('Self Enquiry', 'Company Invited')

GROUP BY TypeofContact

ORDER BY ConversionRate DESC;



-- Question 8: Customer distribution by city tier

SELECT
    CityTier,
    COUNT(*) AS TotalCustomers,

    CAST(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dbo.Tourism_Cleaned)
        AS DECIMAL(10,2)
    ) AS CustomerShare

FROM dbo.Tourism_Cleaned

GROUP BY CityTier

ORDER BY CityTier;



-- Sales performance by city tier

SELECT
    CityTier,

    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT))
        AS TotalPurchases,

    COUNT(*) - SUM(CAST(ProdTaken AS INT))
        AS NonPurchases,

    CAST(
        SUM(CAST(ProdTaken AS INT)) * 100.0
        / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.Tourism_Cleaned

GROUP BY CityTier

ORDER BY ConversionRate DESC;



-- Question 9: Higher-star property preferences

SELECT
    PreferredPropertyStar,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    CAST(
        AVG(CAST(ProdTaken AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.Tourism_Cleaned

WHERE PreferredPropertyStar IN (4, 5)

GROUP BY PreferredPropertyStar

ORDER BY PreferredPropertyStar;



-- Explore follow-up frequency

SELECT
    NumberOfFollowups,
    COUNT(*) AS CustomerCount

FROM dbo.Tourism_Cleaned

WHERE PreferredPropertyStar IN (4, 5)

GROUP BY NumberOfFollowups

ORDER BY NumberOfFollowups;



-- Product and follow-up conversion analysis

SELECT
    ProductPitched,
    NumberOfFollowups,

    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    CAST(
        AVG(CAST(ProdTaken AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM dbo.Tourism_Cleaned

WHERE PreferredPropertyStar IN (4, 5)
AND NumberOfFollowups IS NOT NULL

GROUP BY
    ProductPitched,
    NumberOfFollowups

ORDER BY
    ProductPitched,
    NumberOfFollowups;



    -- Question 9: Best product and follow-up combinations

SELECT
    ProductPitched,
    NumberOfFollowups,
    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    CAST(
        AVG(CAST(ProdTaken AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS ConversionRate



-- Question 9: Product conversion heatmap
-- for higher-star property customers

SELECT
    ProductPitched,

    CAST(AVG(CASE WHEN NumberOfFollowups = 1
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup1,

    CAST(AVG(CASE WHEN NumberOfFollowups = 2
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup2,

    CAST(AVG(CASE WHEN NumberOfFollowups = 3
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup3,

    CAST(AVG(CASE WHEN NumberOfFollowups = 4
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup4,

    CAST(AVG(CASE WHEN NumberOfFollowups = 5
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup5,

    CAST(AVG(CASE WHEN NumberOfFollowups = 6
        THEN CAST(ProdTaken AS FLOAT) END)
        * 100 AS DECIMAL(10,2)) AS Followup6

FROM dbo.Tourism_Cleaned

WHERE PreferredPropertyStar IN (4, 5)

GROUP BY ProductPitched

ORDER BY ProductPitched;



-- Question 10: Sales pitch duration and conversion

SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(DurationOfPitch) AS ValidRecords,
    COUNT(*) - COUNT(DurationOfPitch) AS MissingDuration,
    MIN(DurationOfPitch) AS MinimumDuration,
    MAX(DurationOfPitch) AS MaximumDuration,
    CAST(
        AVG(CAST(DurationOfPitch AS FLOAT))
        AS DECIMAL(10,2)
    ) AS AverageDuration
FROM dbo.Tourism_Cleaned;




-- Average pitch duration by purchase decision

SELECT
    CASE
        WHEN ProdTaken = 1 THEN 'Purchased'
        ELSE 'Not Purchased'
    END AS PurchaseStatus,

    COUNT(*) AS TotalCustomers,

    CAST(
        AVG(CAST(DurationOfPitch AS FLOAT))
        AS DECIMAL(10,2)
    ) AS AveragePitchDuration,

    MIN(DurationOfPitch) AS MinimumDuration,
    MAX(DurationOfPitch) AS MaximumDuration

FROM dbo.Tourism_Cleaned

WHERE DurationOfPitch IS NOT NULL

GROUP BY ProdTaken;




-- Conversion rate by pitch duration

;WITH PitchData AS
(
    SELECT
        CustomerID,
        ProdTaken,

        CASE
            WHEN DurationOfPitch <= 10
                THEN '01. Short (0-10)'

            WHEN DurationOfPitch <= 20
                THEN '02. Medium (10-20)'

            WHEN DurationOfPitch <= 30
                THEN '03. Long (20-30)'

            ELSE '04. Extended (30+)'

        END AS PitchDurationBand

    FROM dbo.Tourism_Cleaned

    WHERE DurationOfPitch IS NOT NULL
)

SELECT
    PitchDurationBand,
    COUNT(*) AS TotalCustomers,

    SUM(CAST(ProdTaken AS INT)) AS TotalPurchases,

    CAST(
        AVG(CAST(ProdTaken AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS ConversionRate

FROM PitchData

GROUP BY PitchDurationBand

ORDER BY PitchDurationBand;



SELECT COUNT(*) AS TotalCustomers
FROM dbo.vw_CustomerAnalysis;




USE TourismAnalytics;

SELECT *
FROM dbo.vw_CustomerAnalysis
ORDER BY CustomerID;
