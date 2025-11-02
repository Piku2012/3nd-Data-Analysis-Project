CREATE DATABASE mobiledata;
USE mobiledata; 

-- SELECT * FROM mobiledata.mobileD
-- ï»¿ P_Id

-- Finding duplicates
SELECT Product_Name, COUNT(*) AS duplicate_count
FROM mobiledata.mobileD
GROUP BY Product_Name
HAVING COUNT(*) > 1;

-- Finding Null Values

SELECT
  
  SUM(CASE WHEN Product_Name IS NULL THEN 1 ELSE 0 END) AS Null_Product_Name,
  SUM(CASE WHEN Price IS NULL THEN 1 ELSE 0 END) AS Null_Price,
  SUM(CASE WHEN Reviews IS NULL THEN 1 ELSE 0 END) AS Null_Reviews,
  SUM(CASE WHEN RAM IS NULL THEN 1 ELSE 0 END) AS Null_RAM,
  SUM(CASE WHEN P_Storage IS NULL THEN 1 ELSE 0 END) AS Null_P_Storage,
  SUM(CASE WHEN Rear_Camera IS NULL THEN 1 ELSE 0 END) AS Null_Rear_Camera,
  SUM(CASE WHEN Front_Camera IS NULL THEN 1 ELSE 0 END) AS Null_Front_Camera,
  SUM(CASE WHEN Battery IS NULL THEN 1 ELSE 0 END) AS Null_Battery,
  SUM(CASE WHEN Processor IS NULL THEN 1 ELSE 0 END) AS Null_Processor,
  SUM(CASE WHEN Warranty IS NULL THEN 1 ELSE 0 END) AS Null_Warranty
FROM mobiledata.mobileD;

-- Total number of mobiles
SELECT COUNT(*) FROM mobiledata.mobileD;

-- Average price of mobiles
SELECT AVG(price) FROM mobiledata.mobileD;

-- Count of mobiles by RAM
SELECT ram, COUNT(*) AS Count FROM mobiledata.mobileD GROUP BY ram ORDER BY Count DESC;

-- Average price by storage
SELECT P_storage, ROUND(AVG(price),2) AS avg_price
FROM mobiledata.mobileD
GROUP BY P_storage
ORDER BY avg_price DESC;

-- Mobiles with highest battery capacity
SELECT product_name, battery, price
FROM mobiledata.mobileD
ORDER BY battery DESC
LIMIT 10;

-- Find top-rated (most reviewed) phones under ₹25,000
SELECT product_name, price, reviews
FROM mobiledata.mobileD
WHERE price < 25000
ORDER BY reviews DESC
LIMIT 10;

-- Processor Popularity

SELECT processor, COUNT(*) AS count
FROM mobiledata.mobileD
GROUP BY processor
ORDER BY count DESC;

-- (Code for removing a column from the table)

ALTER TABLE mobiledata.md
ADD COLUMN Launch_Year YEAR;

-- (Code for removing a column from the table)SELECT * FROM mobiledata.mobileD;

ALTER TABLE mobiledata.mobileD
DROP COLUMN Launch_Year;




