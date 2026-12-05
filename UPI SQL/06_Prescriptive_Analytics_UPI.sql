---			PRESCRIPTIVE ANALYTICS (based on the exploratory risk segments)			---

-- 1. Recommended Action by Risk Level
SELECT
    Risk_Level,
    COUNT(*) AS Transaction_Count,
    CASE
        WHEN Risk_Level = 'Low'
            THEN 'Process normally and continue routine monitoring'
        WHEN Risk_Level = 'Medium'
            THEN 'Apply additional monitoring and transaction review'
        WHEN Risk_Level = 'High'
            THEN 'Flag for enhanced review and possible verification'
    END AS Recommended_Action
FROM UPI_Risk_Scored
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;

-- 2.High-Risk Transactions
SELECT TOP 100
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
    Risk_Level,
    transaction_status
FROM UPI_Risk_Scored
WHERE Risk_Level = 'High'
ORDER BY
    Risk_Score DESC,
    [amount (INR)] DESC;


-- 3. Risk Level and Transaction Status
SELECT
    Risk_Level,
    transaction_status,
    COUNT(*) AS Transaction_Count
FROM UPI_Risk_Scored
GROUP BY
    Risk_Level,
    transaction_status
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END,
    transaction_status;

-- 4. High-Risk Transaction Value
SELECT
    Risk_Level,
    COUNT(*) AS Transaction_Count,
    SUM([amount (INR)]) AS Total_Transaction_Amount,
    AVG(CAST([amount (INR)] AS DECIMAL(18,2))) AS Average_Transaction_Amount
FROM UPI_Risk_Scored
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;

-- 5.Business Action Summary
SELECT
    Risk_Level,
    COUNT(*) AS Transaction_Count,
    SUM([amount (INR)]) AS Total_Amount,
    CASE
        WHEN Risk_Level = 'Low'
            THEN 'Normal processing and routine monitoring'

        WHEN Risk_Level = 'Medium'
            THEN 'Enhanced monitoring and secondary checks'

        WHEN Risk_Level = 'High'
            THEN 'Priority review, verification, and fraud investigation'
    END AS Recommended_Action
FROM UPI_Risk_Scored
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
    END;