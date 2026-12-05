---			Diagnostic Analytics			---


-- 1. Fraud Rate by Transaction Type
SELECT [transaction type] AS Transaction_Type,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY [transaction type]
ORDER BY Fraud_Rate_Percent;

-- 2. Fraud Rate by Time Period
SELECT time_period AS Time_Period,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY time_period
ORDER BY CASE time_period
		WHEN 'Morning' THEN 1
		WHEN 'Afternoon' THEN 2
		WHEN 'Evening' THEN 3
		WHEN 'Night' THEN 4
		END;

-- 3. Fraud Rate by Device Type
SELECT [device_type] AS Device_Type,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY [device_type]
ORDER BY Fraud_Rate_Percent DESC;

-- 4. Fraud Rate by Network Type
SELECT network_type AS Network_Type,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY network_type
ORDER BY Fraud_Rate_Percent DESC;

-- 5. Fraud Rate by Sender State
SELECT sender_state AS Sender_State,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY sender_state
ORDER BY Fraud_Rate_Percent DESC;

-- 6. Fraud Rate by Sender Bank
SELECT sender_bank AS Sender_bank,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY sender_bank
ORDER BY Fraud_Rate_Percent DESC;

-- 7. Fraud Rate by Receiver Bank
SELECT receiver_bank AS Receiver_bank,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY receiver_bank
ORDER BY Fraud_Rate_Percent DESC;


-- 8. Fraud Rate by Merchant Category
SELECT merchant_category AS  Merchant_Category,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY merchant_category
ORDER BY Fraud_Rate_Percent DESC;

-- 9. Fraud Rate by Amount Band
SELECT amount_band AS  Amount_Band,
		COUNT(*) AS Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL (10,3)
		) AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY amount_band
ORDER BY CASE amount_band
			WHEN 'Low' THEN 1
			WHEN 'Medium' THEN 2
			WHEN 'Moderate' THEN 3
			WHEN 'High' THEN 4
			WHEN 'Very High' THEN 5
		END;

-- 10. Fraud Rate by Month
SELECT  transaction_month,
		transaction_month_name,
		COUNT(*) Total_Transaction,
		SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END) As Fraud_Transactions,
		CAST(100.0*
			SUM(CASE WHEN fraud_flag=1 THEN 1 ELSE 0 END)/
			COUNT(*) AS DECIMAL(10,3)
		)AS Fraud_Rate_Percent
FROM UPI_Transactions
GROUP BY transaction_month,transaction_month_name
ORDER BY transaction_month;
