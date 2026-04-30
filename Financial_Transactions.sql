-- Q1: Display all records from the table
SELECT * 
FROM financial_transactions;

-- Q2: Show Transaction_ID and Amount where Amount > 5000
SELECT Transaction_ID, Amount 
FROM financial_transactions 
WHERE Amount > 5000;

-- Q3: Display unique Payment_Method values
SELECT DISTINCT Payment_Method 
FROM financial_transactions;

-- Q4: Show transactions where Status = 'Pending' AND Amount > 3000
SELECT * 
FROM financial_transactions 
WHERE Status = 'Pending' 
AND Amount > 3000;

-- Q5: Sort transactions by Amount in descending order
SELECT * 
FROM financial_transactions 
ORDER BY Amount DESC;

-- Q6: Find the total transaction amount
SELECT SUM(Amount) AS Total_Amount 
FROM financial_transactions;

-- Q7: Count total number of transactions
SELECT COUNT(*) AS Total_Count 
FROM financial_transactions;

-- Q8: Find the average transaction amount
SELECT AVG(Amount) AS Average_Amount 
FROM financial_transactions;

-- Q9: Find the maximum transaction amount
SELECT MAX(Amount) AS Maximum_Amount 
FROM financial_transactions;

-- Q10: Find the minimum transaction amount
SELECT MIN(Amount) AS Minimum_Amount 
FROM financial_transactions;

-- Q11: Count number of transactions where Status = 'Completed'
SELECT COUNT(*) AS Completed_Count 
FROM financial_transactions 
WHERE Status = 'Completed';

-- Q12: Find total amount for transactions where Payment_Method = 'A'
SELECT SUM(Amount) AS Amount_Pay 
FROM financial_transactions 
WHERE Payment_Method = 'A';

-- Q13: Find total transaction amount per Payment_Method
SELECT Payment_Method, SUM(Amount) AS Amount_Pay 
FROM financial_transactions 
GROUP BY Payment_Method;

-- Q14 - Count number of transactions per Status
SELECT Status, COUNT(*) AS Transaction_Count
FROM financial_transactions
GROUP BY Status;

-- Q15: Find average transaction amount per Payment_Method.
SELECT Payment_Method, AVG(Amount) AS Average_Amount
FROM financial_transactions
GROUP BY Payment_Method; 

-- Q16: Find maximum transaction amount per Status.
SELECT Status, MAX(Amount) AS Maximum_Amount
FROM financial_transactions
GROUP BY Status;

-- Q17: Count transactions for each Payment_Method where Amount > 5000.
SELECT Payment_Method, COUNT(*) AS Transaction_Count
FROM financial_transactions
WHERE Amount > 5000
GROUP BY Payment_Method;

-- Q18: Find total amount per Status where Payment_Method = 'Completed'.
SELECT Status, SUM(Amount) AS Total_Amount
FROM financial_transactions
WHERE Payment_Method = 'A'
GROUP BY Status;

-- Q19: Count number of transactions per Payment_Method sorted by count (descending).
SELECT Payment_Method, COUNT(*) AS Transaction_Count
FROM financial_transactions
GROUP BY Payment_Method
ORDER BY Transaction_Count DESC;

-- Q20: Find average amount per Status sorted by highest average first.
SELECT Status, AVG(Amount) AS Average_Amount
FROM financial_transactions
GROUP BY Status
ORDER BY Average_Amount DESC;

-- Q21:

-- Show all transactions and create a column Amount_Level:- Amount > 7000 → 'High'- else → 'Low'
SELECT * ,
	(CASE
    WHEN Amount > 7000 Then 'High' 
    else 'low'
    end) as amount_level
    From financial_transactions;
    
-- Q13: Show total revenue by cleaned Status
SELECT
	(CASE
		WHEN Status = 'C' THEN 'Completed'
        ELSE STATUS
	END) as Category,
    SUM(Amount) As Total_amt
FROM financial_transactions
GROUP BY Category;
    
-- 14 Find average Amount per category: Amount > 8000 then High, Between 4000 to 8000  Medium Else Low
SELECT
	(CASE
		WHEN Amount > 8000 THEN 'HIGH'
        WHEN Amount BETWEEN 4000 AND 8000 THEN 'MEDIUM'
        ELSE 'LOW'
	END) AS Category,
    AVG(Amount) as avg_amt
FROM financial_transactions
GROUP BY Category;

-- 15: Count transactions per Payment_Method category: When Payment_Method = 'A' or 'B' Then 'Card' ELSE Other
SELECT 
	(CASE
		WHEN Payment_Method IN('A', 'B') THEN 'CARD'
        ELSE 'OTHER'
        END) AS Category,
        Count(*) AS Transaction_count
FROM financial_transactions
GROUP BY Category;

-- 16: Create Risk_Level: - Amount > 9000 → 'High Risk', - 5000–9000 → 'Medium Risk', - else → 'Low Risk'
SELECT*,
	(CASE
		WHEN AMOUNT > 9000 THEN 'High-risk'
        WHEN Amount BETWEEN 5000 AND 9000 THEN 'medium-risk'
        ELSE 'low risk'
	END) AS Risk_level
FROM financial_transactions;

-- 17: Label transactions: - Amount > 8000  'Premium' - else → 'Regular'
SELECT *,
	(CASE
		WHEN Amount > 8000 THEN 'Premium'
        ELSE 'Regular'
	END) AS Category
FROM financial_transactions;