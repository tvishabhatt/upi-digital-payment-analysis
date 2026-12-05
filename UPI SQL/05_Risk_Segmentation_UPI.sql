---         EXPLORATORY RULE-BASED RISK SEGMENTS (NOT A VALIDATED MODEL)         ---
-- Honest note: the Python notebook showed that machine-learning models cannot predict fraud
-- on this synthetic data (ROC-AUC about 0.5), and chi-square tests show the fraud flag is
-- almost unrelated to the other columns. This score picks the highest-fraud category of each
-- column from the SAME data, so it only DESCRIBES this dataset. Test: categories chosen on
-- Jan-Jun gave a fraud rate of 0.22% on Jul-Dec against 0.20% overall (no real lift).
-- Use the risk levels for segmentation and monitoring ideas, not as a fraud predictor.

-- 1. CREATE RISK SCORE AND FINAL RISK LEVEL


DROP TABLE IF EXISTS dbo.UPI_Risk_Scored;
GO

WITH RiskScored AS
(
    SELECT
        *,
        (
            CASE WHEN [transaction type] = 'Recharge' THEN 1 ELSE 0 END
            + CASE WHEN time_period = 'Night' THEN 1 ELSE 0 END
            + CASE WHEN device_type = 'Web' THEN 1 ELSE 0 END
            + CASE WHEN network_type = 'WiFi' THEN 1 ELSE 0 END
            + CASE WHEN sender_state = 'Karnataka' THEN 1 ELSE 0 END
            + CASE WHEN sender_bank = 'Kotak' THEN 1 ELSE 0 END
            + CASE WHEN receiver_bank = 'IndusInd' THEN 1 ELSE 0 END
            + CASE WHEN merchant_category = 'Shopping' THEN 1 ELSE 0 END
            + CASE WHEN amount_band = 'Very High' THEN 1 ELSE 0 END
            + CASE WHEN transaction_month_name = 'July' THEN 1 ELSE 0 END
        ) AS Risk_Score
    FROM dbo.UPI_Transactions
)
SELECT
    *,
    CASE
        WHEN Risk_Score <= 1 THEN 'Low'
        WHEN Risk_Score <= 3 THEN 'Medium'
        ELSE 'High'
    END AS Risk_Level
INTO UPI_Risk_Scored
FROM RiskScored;
GO

-- 2. VIEW HIGH-RISK TRANSACTIONS
SELECT TOP 20
    [transaction id],
    [amount (INR)],
    [transaction type],
    time_period,
    device_type,
    network_type,
    sender_state,
    sender_bank,
    receiver_bank,
    merchant_category,
    amount_band,
    transaction_month_name,
    Risk_Score,
    Risk_Level
FROM UPI_Risk_Scored
WHERE Risk_Level = 'High'
ORDER BY
    Risk_Score DESC,
    [amount (INR)] DESC;



-- 3. RISK LEVEL DISTRIBUTION
SELECT
    Risk_Level,
    COUNT(*) AS Transaction_Count,
    CAST(100.0 * 
        COUNT(*) / 
        SUM(COUNT(*)) OVER () AS DECIMAL(10,2)
    ) AS Percentage_Share
FROM UPI_Risk_Scored
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;


-- 4. VALIDATE RISK LEVEL AGAINST HISTORICAL FRAUD
SELECT
    Risk_Level,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN fraud_flag = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
    CAST(100.0 *
        SUM(CASE WHEN fraud_flag = 1 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(10,3)
        ) AS Historical_Fraud_Rate

FROM UPI_Risk_Scored
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;


-- 5. HISTORICAL FRAUD RATE BY EXACT RISK SCORE
SELECT
    Risk_Score,
    COUNT(*) AS Transaction_Count,
    SUM(CASE  WHEN fraud_flag = 1 THEN 1  ELSE 0 END ) AS Fraud_Transactions,

    CAST( 100.0 *
        SUM( CASE WHEN fraud_flag = 1 THEN 1 ELSE 0 END )
        / COUNT(*) AS DECIMAL(10,3)
     ) AS Historical_Fraud_Rate
FROM UPI_Risk_Scored
GROUP BY Risk_Score
ORDER BY Risk_Score;