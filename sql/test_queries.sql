-- Check counts
SELECT COUNT(*) FROM Staging_Customers;
SELECT COUNT(*) FROM Dim_Customers;

-- See cleaned data
SELECT city, COUNT(*) FROM Dim_Customers GROUP BY city;

-- See policy distribution
SELECT policy_status, COUNT(*) FROM Dim_Customers GROUP BY policy_status;

-- Check ETL log
SELECT * FROM ETL_Job_Log ORDER BY RunDate DESC;
