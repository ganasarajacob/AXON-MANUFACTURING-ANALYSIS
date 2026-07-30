create database project3;
use project3;
-- checking row counts of all imported tables
SELECT 'DIM_BUYER' AS Table_Name, COUNT(*) AS Row_Count FROM DIM_BUYER
UNION ALL
SELECT 'DIM_CUSTOMER', COUNT(*) FROM DIM_CUSTOMER
UNION ALL
SELECT 'DIM_EMPLOYEE', COUNT(*) FROM DIM_EMPLOYEE
UNION ALL
SELECT 'DIM_OPERATION', COUNT(*) FROM DIM_OPERATION
UNION ALL
SELECT 'DIM_DEPARTMENT', COUNT(*) FROM DIM_DEPARTMENT
UNION ALL
SELECT 'DIM_MACHINE', COUNT(*) FROM DIM_MACHINE
UNION ALL
SELECT 'DIM_ITEM', COUNT(*) FROM DIM_ITEM
UNION ALL
SELECT 'DIM_DATE', COUNT(*) FROM DIM_DATE
UNION ALL
SELECT 'fact_production', COUNT(*) FROM fact_production;
-- -----------------------------------------------------------------------------------------------------
-- check and load all tables
select * from dim_department;
select * from dim_buyer;
select * from dim_customer;
select * from dim_employee;
select * from dim_operation;
select * from dim_machine;
select * from dim_item;
select * from dim_date;
select * from fact_production;

-- -------------------------------------------------------------------------------
    -- KPI1
SELECT CONCAT(ROUND(SUM(Today_Manufactured_Qty)/1000000,2), ' M') AS Total_Manufactured_Qty
FROM fact_production;
-- -----------------------------------------------------------------------------------
-- KPI2
SELECT CONCAT(ROUND(SUM(Rejected_Qty)/1000,2), 'K') AS Total_Rejected_Qty
FROM fact_production;
-- ---------------------------------------------------------------------------------
-- -------------------------------------------------------------------------
-- KPI3 TOTAL PROCESSED QTY
SELECT CONCAT(ROUND(SUM(Processed_Qty)/1000000,2), 'M') AS Total_Processed_Qty
FROM fact_production;
-- ------------------------------------------------------------------------------------
-- KPI4 WASTAGE QTY IN PERCENTAGE
SELECT 
    CONCAT(
        ROUND(
            (SUM(Rejected_Qty) / SUM(Processed_Qty)) * 100,
            2
        ),
        '%'
    ) AS Wastage_Percentage
FROM fact_production;
-- ------------------------------------------------

-- KPI 5 EMPLOYEE WISE REJECTED QTY
SELECT 
    e.Employee_Name,
    CONCAT(ROUND(SUM(f.Rejected_Qty)/1000,2), 'K') AS Total_Rejected_Qty
FROM fact_production f
JOIN dim_employee e
    ON f.Employee_Code = e.Employee_Code
GROUP BY e.Employee_Name
ORDER BY SUM(f.Rejected_Qty) DESC;
-- --------------------------------------------------------
-- KPI 6 MACHINE WISE REJECTED QTY(TOP 5)
SELECT
    f.Machine_Code,
    CONCAT(ROUND(SUM(f.Rejected_Qty) / 1000, 2), 'K') AS Total_Rejected_Qty
FROM fact_production f
GROUP BY f.Machine_Code
ORDER BY SUM(f.Rejected_Qty) DESC
LIMIT 5;
-- -------------------------------------------------------------
-- KPI 7 PRODUCTION COMPARISON TREND
SELECT
    d.Month_Name,
    ROUND(SUM(f.Produces_Qty) / 1000000, 2) AS Total_Production_Qty_M
FROM fact_production f
JOIN dim_date d
    ON f.Date_FK = d.Date
GROUP BY d.Month_Number, d.Month_Name
ORDER BY d.Month_Number;
-- ----------------------------------------------------------------------------------------------------------------
-- KPI8 MANUFACTURE VS REJECTED
SELECT
    d.Month_Name,
    CONCAT(ROUND(SUM(f.Today_Manufactured_Qty) / 1000000, 2), 'M') AS Manufactured_Qty,
    CONCAT(ROUND(SUM(f.Rejected_Qty) / 1000, 2), 'K') AS Rejected_Qty
FROM fact_production f
JOIN dim_date d
    ON f.Date_FK = d.Date
GROUP BY d.Month_Number, d.Month_Name
ORDER BY d.Month_Number;
-- -------------------------------------------------------------------------------------------------
-- KPI 9 DEPARTMENT WISE MANUFACTURE AND REJECTED
SELECT
    d.Dept_Name,
    CONCAT(ROUND(SUM(f.Today_Manufactured_Qty) / 1000000, 2), 'M') AS Manufactured_Qty,
    CONCAT(ROUND(SUM(f.Rejected_Qty) / 1000000, 2), 'M') AS Rejected_Qty
FROM fact_production f
JOIN dim_department d
    ON f.Dept_ID = d.Dept_ID
GROUP BY d.Dept_Name
ORDER BY SUM(f.Today_Manufactured_Qty) DESC;
