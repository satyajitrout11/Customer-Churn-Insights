use project;
Select * from churn;

-- Total Customers
select count(*)as Total_Customers from churn;

-- Total churn
select count(*) as Total_Churn from churn where churn='yes';

-- Total Retained
select count(*) as Total_Churn from churn where churn='no';

-- Overrall 
select churn,count(*)As Total from churn group by churn;

-- Churn by payment method
select contract,count(churn)as churn from churn where churn='yes' group by contract;

-- Retained by Contract
select contract,count(churn)as churn from churn where churn='no' group by contract;

-- Avg Monthly Charges
select churn,round(avg(Monthlycharges),2)As Monthly_Charges from churn group by churn;

-- Payment Method
SELECT
    paymentmethod,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS Churn_Yes,
    SUM(CASE WHEN churn = 'No'  THEN 1 ELSE 0 END) AS Churn_No,
    COUNT(*) AS Total_Customers
FROM churn
GROUP BY paymentmethod;

   






