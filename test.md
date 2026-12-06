# UPI Digital Payment Analysis

Analysis of 250,000 simulated UPI transactions from 2024: how people pay, where fraud flags appear, and whether fraud can be predicted. Python for cleaning and modelling, SQL Server for analysis, Power BI for the dashboard.

## Business questions
1. How do UPI payments behave across time, transaction type and amount?
2. How often are transactions flagged as fraud, and does the fraud rate differ by category?
3. Can machine learning predict which transactions are fraudulent?

## Data
- **Source:** [UPI Transactions 2024 Dataset](https://www.kaggle.com/datasets/skullagos5246/upi-transactions-2024-dataset) on Kaggle. The dataset is simulated, not real bank data.
- **Size:** 250,000 transactions from 1 Jan to 30 Dec 2024, 17 original columns. The cleaned file has 23 columns after adding six derived fields (month number and name, time period, amount band, success flag, fraud status).
- **Target:** `fraud_flag` (1 = flagged as fraud). **480 transactions (0.192%)** are flagged, so the data is extremely imbalanced.
- **Files:** `data/upi_transactions_2024.csv` (raw) and `data/UPI_Cleaned.csv` (cleaned, 250,000 rows, no missing values, no duplicate transaction IDs).

## What I did
1. **Python (notebook):** cleaned the data, engineered features, and compared four models (Logistic Regression, Random Forest, Decision Tree, XGBoost) with a stratified split and class weights.
2. **SQL Server:** loaded the cleaned data, validated it, and wrote descriptive, diagnostic, risk-segmentation and prescriptive queries.
3. **Power BI:** a five-page dashboard (Executive Overview, Transaction Behavior, Fraud & Risk Analysis, Geographic & Banking Risk, Risk Monitoring).

## Files
| File | Purpose |
|---|---|
| `notebook/UPI_Digital_Payment_Analysis.ipynb` | Cleaning, EDA, models, chi-square tests |
| `UPI SQL/01_Load_data_UPI.sql` | Create database and table, load the CSV |
| `UPI SQL/02_Data_validation_UPI.sql` | Row counts, missing values, duplicates, invalid amounts |
| `UPI SQL/03_Descriptive_Analytics_UPI.sql` | What happened |
| `UPI SQL/04_Diagnostic_Analytics_UPI.sql` | Fraud and volume by category |
| `UPI SQL/05_Risk_Segmentation_UPI.sql` | Exploratory rule-based risk levels |
| `UPI SQL/06_Prescriptive_Analytics_UPI.sql` | Recommended actions |
| `dashboard/` | Power BI file (`.pbix`) |

Run the SQL files in numeric order.

## Key findings
- **Scale:** 250,000 transactions worth INR 327.94M. The average is INR 1,312 and the median INR 629. The success rate is 95.05%.
- **Mix:** P2P is 45% of transactions (112,445), P2M 35% (87,660), Bill Payment 15% (37,368) and Recharge 5% (12,527).
- **Timing:** Evening is the busiest period (78,142 transactions) and Night the quietest (41,312). The busiest hour is 19:00 (21,232 transactions). Volume is steady across months, between 19,759 and 21,333 per month.
- **Fraud is rare:** 480 flagged transactions, a 0.192% rate.
- **Fraud rates barely differ by category.** They range from about 0.17% to 0.30% (Very High amounts at 0.30% are the top). Chi-square tests on 10 columns show no clear link to fraud: 8 columns have p-values between 0.24 and 0.97, while amount band (0.048) and sender age group (0.026) are only just below 0.05, which is expected by chance when testing 10 columns.
- **Models cannot predict fraud:** ROC-AUC is 46.1% (Logistic), 51.7% (Random Forest), 49.6% (Decision Tree) and 46.4% (XGBoost), which is no better than random guessing. A model that never predicts fraud is already 99.81% accurate, so accuracy is not a useful score here.
- **Exploratory risk levels:** the rule-based score puts 2,571 transactions in High risk with a 0.43% fraud rate (11 cases), against 0.24% for Medium and 0.17% for Low. This is **in-sample**: the categories were chosen from the same data. When categories were chosen on Jan to Jun and tested on Jul to Dec, High risk showed no real lift (0.22% against 0.20% overall).

## Conclusion
On this dataset the fraud flag carries no learnable pattern. I tested this with four models and statistical tests, and I report it rather than inflate results. The risk levels are provided for segmentation and monitoring ideas, not as a fraud predictor.

## Limitations
- The data is simulated, so the patterns do not reflect real UPI fraud behaviour.
- With only 480 fraud cases, small differences between categories are mostly noise.
- The risk score is built and evaluated on the same data (in-sample).
- No device history, customer history or real-time features are available.
- Amounts are in INR and the dashboard shows the rupee symbol.

## How to run
1. **Notebook:** `pip install pandas numpy scikit-learn xgboost matplotlib seaborn scipy jupyter`, then run all cells. The notebook reads `../data/upi_transactions_2024.csv`, so keep the folder layout above.
2. **SQL Server:** open `UPI SQL/01_Load_data_UPI.sql`, set the CSV path in the `BULK INSERT` line to where `UPI_Cleaned.csv` is saved, and run the files in order.
3. **Dashboard:** open the `.pbix` in Power BI Desktop and refresh from the SQL Server table.

## Tools
Python (pandas, scikit-learn, XGBoost, SciPy), SQL Server (T-SQL, CTEs, window functions), Power BI.

## Author
*Bhatt Tvisha* | M.Sc. FinTech | *[https://www.linkedin.com/in/tvisha-bhatt-697212247/]* | *[tvishabhatt1909@gmail.com]*
#
