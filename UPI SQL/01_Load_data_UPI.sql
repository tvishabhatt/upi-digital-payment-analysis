---          Load Data           ---
CREATE DATABASE UPIDigitalPaymentAnalysis;
GO

USE UPIDigitalPaymentAnalysis;
GO

CREATE TABLE UPI_Transactions
(
    [transaction id]       VARCHAR(20)  NOT NULL,
    [timestamp]             DATETIME2    NOT NULL,
    [transaction type]      VARCHAR(30)  NOT NULL,
    [merchant_category]     VARCHAR(30)  NOT NULL,
    [amount (INR)]          INT          NOT NULL,
    [transaction_status]    VARCHAR(10)  NOT NULL,
    [sender_age_group]      VARCHAR(10)  NOT NULL,
    [receiver_age_group]    VARCHAR(10)  NOT NULL,
    [sender_state]          VARCHAR(30)  NOT NULL,
    [sender_bank]           VARCHAR(20)  NOT NULL,
    [receiver_bank]         VARCHAR(20)  NOT NULL,
    [device_type]           VARCHAR(15)  NOT NULL,
    [network_type]          VARCHAR(10)  NOT NULL,
    [fraud_flag]            BIT          NOT NULL,
    [hour_of_day]           TINYINT      NOT NULL,
    [day_of_week]           VARCHAR(15)  NOT NULL,
    [is_weekend]            BIT          NOT NULL,
    [transaction_month]     TINYINT      NOT NULL,
    [transaction_month_name] VARCHAR(15) NOT NULL,
    [time_period]           VARCHAR(15)  NOT NULL,
    [is_successful]         BIT          NOT NULL,
    [amount_band]           VARCHAR(15)  NOT NULL,
    [fraud_status]          VARCHAR(15)  NOT NULL
);
GO

SELECT COUNT(*) AS Rows_before_load -- should be 0
FROM UPI_Transactions;

BULK INSERT dbo.UPI_Transactions
FROM 'D:\PRACTICE OF DA\Excel\UPI Digital Payment Analysis\data\UPI_Cleaned.csv'
WITH
(
    FIRSTROW = 2,
    FORMAT = 'CSV',
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

SELECT COUNT(*) AS CurrentRows
FROM dbo.UPI_Transactions;

SELECT
    fraud_flag,
    COUNT(*) AS Transaction_Count
FROM dbo.UPI_Transactions
GROUP BY fraud_flag
ORDER BY fraud_flag;


SELECT
    COUNT(*) AS Column_Count
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'UPI_Transactions';
