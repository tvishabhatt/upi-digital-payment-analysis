---			 Data Validation			 ---

-- 1.Total Records
SELECT COUNT(*) AS Total_Records
FROM UPI_Transactions;

-- 2.Duplicate Transaction IDs
SELECT
    COUNT(*) AS Duplicate_Transaction_IDs
FROM
(
    SELECT [transaction id]
    FROM UPI_Transactions
    GROUP BY [transaction id]
    HAVING COUNT(*) > 1
) AS Duplicates;

-- Check NULL values
SELECT 
	SUM(CASE WHEN [transaction id] IS NULL THEN 1 ELSE 0 END)AS Null_Transaction_ID,
	SUM(CASE WHEN [timestamp] IS NULL THEN 1 ELSE 0 END)AS Null_Timestamp,
	SUM(CASE WHEN [amount (INR)] IS NULL THEN 1 ELSE 0 END)AS Null_Amount,
	SUM(CASE WHEN fraud_flag IS NULL THEN 1 ELSE 0 END)AS Null_Fraud_Flag
FROM UPI_Transactions;

-- Check invalid transaction amounts
SELECT COUNT(*) AS Invalid_Amounts
FROM UPI_Transactions
WHERE [amount (INR)] <=0;

--- Check transaction status
SELECT transaction_status,
       COUNT(*) AS Transaction_count
FROM UPI_Transactions
GROUP BY transaction_status;

-- Check fraud flag
SELECT fraud_flag,
       COUNT(*) AS Transaction_Count
FROM UPI_Transactions
GROUP BY fraud_flag
ORDER BY fraud_flag;

-- Check Amount Range
SELECT 
    MIN([amount (INR)]) As Minimum_Amount,
    MAX([amount (INR)])As Maximum_Amount,
    AVG(CAST([amount (INR)]As DECIMAL(18,2))) AS Average_Amount
FROM UPI_Transactions;

SELECT TOP 10
    [transaction id],
    [amount (INR)],
    transaction_month,
    transaction_month_name,
    time_period,
    is_successful,
    amount_band,
    fraud_status
FROM UPI_Transactions;

