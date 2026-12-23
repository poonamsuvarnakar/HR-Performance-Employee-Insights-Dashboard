-- PeoplePulse | MySQL 8.0 | Run in a dedicated schema
CREATE DATABASE IF NOT EXISTS peoplepulse;
USE peoplepulse;
-- Import the original CSV into hr_raw using MySQL Workbench Table Data Import Wizard
-- (choose existing table hr_raw), or enable LOCAL INFILE and use the command below.
CREATE TABLE IF NOT EXISTS hr_raw (
  `Employee_Name` VARCHAR(255),
  `EmpID` VARCHAR(255),
  `MarriedID` VARCHAR(255),
  `MaritalStatusID` VARCHAR(255),
  `GenderID` VARCHAR(255),
  `EmpStatusID` VARCHAR(255),
  `DeptID` VARCHAR(255),
  `PerfScoreID` VARCHAR(255),
  `FromDiversityJobFairID` VARCHAR(255),
  `Salary` VARCHAR(255),
  `Termd` VARCHAR(255),
  `PositionID` VARCHAR(255),
  `Position` VARCHAR(255),
  `State` VARCHAR(255),
  `Zip` VARCHAR(255),
  `DOB` VARCHAR(255),
  `Sex` VARCHAR(255),
  `MaritalDesc` VARCHAR(255),
  `CitizenDesc` VARCHAR(255),
  `HispanicLatino` VARCHAR(255),
  `RaceDesc` VARCHAR(255),
  `DateofHire` VARCHAR(255),
  `DateofTermination` VARCHAR(255),
  `TermReason` VARCHAR(255),
  `EmploymentStatus` VARCHAR(255),
  `Department` VARCHAR(255),
  `ManagerName` VARCHAR(255),
  `ManagerID` VARCHAR(255),
  `RecruitmentSource` VARCHAR(255),
  `PerformanceScore` VARCHAR(255),
  `EngagementSurvey` VARCHAR(255),
  `EmpSatisfaction` VARCHAR(255),
  `SpecialProjectsCount` VARCHAR(255),
  `LastPerformanceReview_Date` VARCHAR(255),
  `DaysLateLast30` VARCHAR(255),
  `Absences` VARCHAR(255)
);
-- Start with an empty staging table; do not import twice.
-- LOAD DATA LOCAL INFILE 'C:/path/HRDataset(1).csv' INTO TABLE hr_raw
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n'
-- IGNORE 1 LINES;

-- Audit before cleaning
SELECT COUNT(*) AS rows_loaded, COUNT(DISTINCT EmpID) AS unique_employees FROM hr_raw;
SELECT EmpID, COUNT(*) AS occurrences FROM hr_raw GROUP BY EmpID HAVING COUNT(*) > 1;
SELECT SUM(NULLIF(TRIM(DateofTermination),'') IS NULL) AS missing_exit_dates,
       SUM(NULLIF(TRIM(ManagerID),'') IS NULL) AS missing_manager_ids FROM hr_raw;
-- Resolve conflicting duplicate employee IDs before proceeding; exact duplicates are removed below.
-- Rebuild only the derived table, never the source.
DROP TABLE IF EXISTS hr_clean;
CREATE TABLE hr_clean AS
SELECT DISTINCT
  REGEXP_REPLACE(NULLIF(TRIM(`Employee_Name`),''), '[[:space:]]+', ' ') AS `Employee_Name`,
  CAST(NULLIF(TRIM(`EmpID`),'') AS SIGNED) AS `EmpID`,
  CAST(NULLIF(TRIM(`MarriedID`),'') AS SIGNED) AS `MarriedID`,
  CAST(NULLIF(TRIM(`MaritalStatusID`),'') AS SIGNED) AS `MaritalStatusID`,
  CAST(NULLIF(TRIM(`GenderID`),'') AS SIGNED) AS `GenderID`,
  CAST(NULLIF(TRIM(`EmpStatusID`),'') AS SIGNED) AS `EmpStatusID`,
  CAST(NULLIF(TRIM(`DeptID`),'') AS SIGNED) AS `DeptID`,
  CAST(NULLIF(TRIM(`PerfScoreID`),'') AS SIGNED) AS `PerfScoreID`,
  CAST(NULLIF(TRIM(`FromDiversityJobFairID`),'') AS SIGNED) AS `FromDiversityJobFairID`,
  CAST(NULLIF(TRIM(`Salary`),'') AS SIGNED) AS `Salary`,
  CAST(NULLIF(TRIM(`Termd`),'') AS SIGNED) AS `Termd`,
  CAST(NULLIF(TRIM(`PositionID`),'') AS SIGNED) AS `PositionID`,
  NULLIF(TRIM(`Position`),'') AS `Position`,
  NULLIF(TRIM(`State`),'') AS `State`,
  LPAD(NULLIF(TRIM(`Zip`),''),5,'0') AS `Zip`,
  STR_TO_DATE(CONCAT(LEFT(NULLIF(TRIM(`DOB`),''),6),'19',RIGHT(NULLIF(TRIM(`DOB`),''),2)), '%m/%d/%Y') AS `DOB`,
  UPPER(NULLIF(TRIM(`Sex`),'')) AS `Sex`,
  NULLIF(TRIM(`MaritalDesc`),'') AS `MaritalDesc`,
  NULLIF(TRIM(`CitizenDesc`),'') AS `CitizenDesc`,
  CASE LOWER(NULLIF(TRIM(`HispanicLatino`),'')) WHEN 'yes' THEN 'Yes' WHEN 'no' THEN 'No' ELSE NULLIF(TRIM(`HispanicLatino`),'') END AS `HispanicLatino`,
  NULLIF(TRIM(`RaceDesc`),'') AS `RaceDesc`,
  STR_TO_DATE(NULLIF(TRIM(`DateofHire`),''), '%m/%d/%Y') AS `DateofHire`,
  STR_TO_DATE(NULLIF(TRIM(`DateofTermination`),''), '%m/%d/%Y') AS `DateofTermination`,
  NULLIF(TRIM(`TermReason`),'') AS `TermReason`,
  NULLIF(TRIM(`EmploymentStatus`),'') AS `EmploymentStatus`,
  NULLIF(TRIM(`Department`),'') AS `Department`,
  NULLIF(TRIM(`ManagerName`),'') AS `ManagerName`,
  CAST(NULLIF(TRIM(`ManagerID`),'') AS UNSIGNED) AS `ManagerID`,
  NULLIF(TRIM(`RecruitmentSource`),'') AS `RecruitmentSource`,
  NULLIF(TRIM(`PerformanceScore`),'') AS `PerformanceScore`,
  CAST(NULLIF(TRIM(`EngagementSurvey`),'') AS DECIMAL(5,2)) AS `EngagementSurvey`,
  CAST(NULLIF(TRIM(`EmpSatisfaction`),'') AS SIGNED) AS `EmpSatisfaction`,
  CAST(NULLIF(TRIM(`SpecialProjectsCount`),'') AS SIGNED) AS `SpecialProjectsCount`,
  STR_TO_DATE(NULLIF(TRIM(`LastPerformanceReview_Date`),''), '%m/%d/%Y') AS `LastPerformanceReview_Date`,
  CAST(NULLIF(TRIM(`DaysLateLast30`),'') AS SIGNED) AS `DaysLateLast30`,
  CAST(NULLIF(TRIM(`Absences`),'') AS SIGNED) AS `Absences`
FROM hr_raw;
-- DOB uses 19xx because the supplied dataset contains twentieth-century birth years.
-- Missing termination dates for active employees and unknown manager IDs remain NULL.
-- Keep N/A-StillEmployed as the original reason label; exclude active rows from exit analysis.
SELECT COUNT(*) AS clean_rows, COUNT(DISTINCT EmpID) AS unique_employees FROM hr_clean;
SELECT * FROM hr_clean WHERE EmpID IS NULL OR Salary <= 0 OR DOB IS NULL OR DateofHire IS NULL
 OR DateofHire < DOB OR DateofTermination < DateofHire
 OR (Termd = 1 AND DateofTermination IS NULL) OR (Termd = 0 AND DateofTermination IS NOT NULL);
-- Add key only after the duplicate audit passes.
ALTER TABLE hr_clean ADD PRIMARY KEY (EmpID);

-- Business analysis / reconciliation with Power BI
SELECT COUNT(*) AS employees, SUM(Termd = 0) AS active_employees,
 SUM(Termd = 1) AS terminated_employees, ROUND(100*AVG(Termd),2) AS terminated_share_pct FROM hr_clean;
SELECT Department, COUNT(*) AS employees FROM hr_clean GROUP BY Department ORDER BY employees DESC;
SELECT Sex, COUNT(*) AS employees FROM hr_clean GROUP BY Sex;
SELECT RecruitmentSource, COUNT(*) AS employees FROM hr_clean GROUP BY RecruitmentSource ORDER BY employees DESC;
SELECT TermReason, COUNT(*) AS exits FROM hr_clean WHERE Termd = 1 GROUP BY TermReason ORDER BY exits DESC;
SELECT EmploymentStatus, COUNT(*) AS employees FROM hr_clean GROUP BY EmploymentStatus;
SELECT ROUND(AVG(Salary),2) AS average_salary FROM hr_clean;
-- Connect Power BI to peoplepulse.hr_clean or export this table to CSV and update the existing query.
SELECT * FROM hr_clean;
