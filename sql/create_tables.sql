-- Staging table
CREATE TABLE Staging_Customers (
    customer_id INT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    city VARCHAR(255),
    policy_status VARCHAR(50)
);

-- Dimensional table
CREATE TABLE Dim_Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    city VARCHAR(255),
    policy_status VARCHAR(50),
    last_updated DATETIME
);

-- ETL job log table
CREATE TABLE ETL_Job_Log (
    JobID INT IDENTITY(1,1) PRIMARY KEY,
    JobName VARCHAR(100),
    RunDate DATETIME DEFAULT GETDATE(),
    RowsInserted INT,
    Status VARCHAR(20),
    Notes VARCHAR(255)
);
