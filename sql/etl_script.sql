CREATE OR ALTER PROCEDURE Run_Customer_ETL
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Clean city values
    UPDATE Staging_Customers SET city = 'New York' WHERE LOWER(city) IN ('new york', 'nyc');
    UPDATE Staging_Customers SET city = 'Chicago' WHERE LOWER(city) = 'chicago';
    UPDATE Staging_Customers SET city = 'London' WHERE LOWER(city) = 'london';
    UPDATE Staging_Customers SET city = 'Tokyo' WHERE LOWER(city) = 'tokyo';
    UPDATE Staging_Customers SET city = 'Paris' WHERE LOWER(city) = 'paris';
    UPDATE Staging_Customers SET city = 'Sydney' WHERE LOWER(city) = 'sydney';

    -- 2. Merge data into Dim_Customers
    MERGE INTO Dim_Customers AS Target
    USING Staging_Customers AS Source
    ON Target.customer_id = Source.customer_id
    WHEN MATCHED THEN
        UPDATE SET
            Target.first_name = Source.first_name,
            Target.last_name = Source.last_name,
            Target.city = Source.city,
            Target.policy_status = Source.policy_status,
            Target.last_updated = GETDATE()
    WHEN NOT MATCHED THEN
        INSERT (customer_id, first_name, last_name, city, policy_status, last_updated)
        VALUES (Source.customer_id, Source.first_name, Source.last_name, Source.city, Source.policy_status, GETDATE());

    -- 3. Log job run
    IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ETL_Job_Log')
    BEGIN
        CREATE TABLE ETL_Job_Log (
            JobID INT IDENTITY(1,1) PRIMARY KEY,
            JobName VARCHAR(100),
            RunDate DATETIME DEFAULT GETDATE(),
            RowsInserted INT,
            Status VARCHAR(20),
            Notes VARCHAR(255)
        );
    END

    INSERT INTO ETL_Job_Log (JobName, RowsInserted, Status, Notes)
    VALUES (
        'Customer_Dim_Upsert',
        (SELECT COUNT(*) FROM Staging_Customers),
        'Success',
        'ETL procedure executed successfully'
    );

    -- 4. Clear staging
    TRUNCATE TABLE Staging_Customers;
END;
GO
