---			 DESCRIPTIVE ANALYTICS			---

-- 1. Total Transaction 
SELECT COUNT(*) AS Total_transaction
FROM UPI_Transactions;


-- 2.Total Amount
SELECT SUM([amount (INR)]) As Total_Transaction_Amount
FROM UPI_Transactions;

-- 3.Total Average of Transaction Amount
SELECT AVG(CAST ([amount (INR)] AS DECIMAL (18,2))) As Total_Average_of_Transaction_Amount
FROM UPI_Transactions;

-- 4.Total Successful Transactions
SELECT SUM(CASE WHEN transaction_status = 'SUCCESS' THEN 1 ELSE 0 END) 
		AS Successful_transactions
FROM UPI_Transactions;

-- 5. Total Failed Transactions
SELECT SUM(CASE WHEN transaction_status = 'FAILED' THEN 1 ELSE 0 END) 
		AS Failed_transactions
FROM UPI_Transactions;

-- 6.Total Rate of Successful Transactions
SELECT CAST(100.0 *
			SUM(CASE WHEN transaction_status = 'SUCCESS' THEN 1 ELSE 0 END)/
			COUNT(*) As DECIMAL(10,2)
			) 
		AS Successful_transactions_Rate
FROM UPI_Transactions;

-- 7.SUM of Fruad Flag
SELECT SUM(CASE WHEN fraud_flag = 1 THEN 1 ELSE 0 END)
		AS Total_Fraud_Flag
FROM UPI_Transactions;

-- 8.Fruad Flag Rate
SELECT CAST(100.0 *
			SUM(CASE WHEN fraud_flag = 1 THEN 1 ELSE 0 END)/
			COUNT(*) As DECIMAL(10,3)
			) 
		AS Fraud_Flag_Rate
FROM UPI_Transactions;

-- 9.Transaction volume by type
-- Which transaction type is used most frequently?
SELECT [transaction type] As Transaction_type,
		Count(*) As Transaction_Count,
		CAST(
			100.0*
			COUNT(*)/
			SUM(COUNT(*)) OVER () AS DECIMAL(10,2) 
		) AS Percentage_Share
FROM UPI_Transactions
GROUP BY [transaction type]
ORDER BY Transaction_Count DESC;

-- 10. Transaction Amount by type
SELECT [transaction type] As Transaction_type,
		Count(*) As Transaction_Count,
		CAST(
			AVG(CAST ([amount (INR)] AS DECIMAL (18,2))) AS decimal (18,2)
		) AS Average_Amount,
		MIN([amount (INR)]) As Minimum_Amount,
		MAX([amount (INR)]) As Maximum_Amount
FROM UPI_Transactions
GROUP BY [transaction type]
ORDER BY Transaction_Count DESC;

-- 11.Monthly Transaction trend
SELECT transaction_month,
	   transaction_month_name,
	   COUNT(*) AS Transaction_Count,
	   SUM([amount (INR)]) As Total_Amount
FROM UPI_Transactions
GROUP BY transaction_month,transaction_month_name
ORDER BY transaction_month;

-- 12.Transaction volume by hour
SELECT hour_of_day,
	   COUNT(*) AS Transaction_Count
FROM UPI_Transactions
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 13.Transaction by Time Period
SELECT time_period,
	   COUNT(*) AS Transaction_Count,
	   CAST (100.0*
			COUNT(*)/
			SUM(COUNT(*)) OVER() AS DECIMAL(10,2)
	   )AS Percentage_Share
FROM UPI_Transactions
GROUP BY time_period
ORDER BY CASE time_period
		WHEN 'Morning' THEN 1
		WHEN 'Afternoon' THEN 2
		WHEN 'Evening' THEN 3
		WHEN 'Night' THEN 4
END;

-- 14.Sucess vs Failure
SELECT  transaction_status,
		COUNT(*) AS Transaction_Count,
	    CAST (100.0*
			 COUNT(*)/
			 SUM(COUNT(*)) OVER() AS DECIMAL(10,2)
		) AS Percentage_Share
FROM UPI_Transactions
GROUP BY transaction_status
ORDER BY Transaction_Count DESC;

-- 14.Fraud Distribution
SELECT fraud_status as Fraud_Status,
	   COUNT(*) AS Transaction_Count,
	   CAST(100.0*
			COUNT(*)/
			SUM(COUNT(*)) OVER () AS DECIMAL(10,3)
	   ) AS Percentage_Share
FROM UPI_Transactions
GROUP BY fraud_status
ORDER BY Transaction_Count DESC;


--- 15.Device and Network Distribution

-- Device Distribution
SELECT device_type As Device_Type,
	   COUNT(*) AS Transaction_Count,
	   CAST(100.0*
			COUNT(*)/
			SUM(COUNT(*)) OVER () AS DECIMAL(10,3)
	   ) AS Percentage_Share
FROM UPI_Transactions
GROUP BY device_type
ORDER BY Transaction_Count DESC;

-- Network Distribution
SELECT network_type As Network_Type,
	   COUNT(*) AS Transaction_Count,
	   CAST(100.0*
			COUNT(*)/
			SUM(COUNT(*)) OVER () AS DECIMAL(10,3)
	   ) AS Percentage_Share
FROM UPI_Transactions
GROUP BY network_type
ORDER BY Transaction_Count DESC;