CREATE DATABASE BankDB;
go
USE BankDB;

-- create table customer
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Churn_Status VARCHAR(20),
    Age INT,
    Gender VARCHAR(10),
    Num_Dependents INT,
    Education_Level VARCHAR(50),
    Marital_Status VARCHAR(30)
);


-- create table Account
CREATE TABLE Account (
    Account_ID INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID INT,
    Income_Range VARCHAR(50),
    Card_Type VARCHAR(30),
    Tenure_Months INT,
    Num_Bank_Products INT,
    Inactive_Months_Last_Year INT,
    Customer_Service_Calls INT,

    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);


-- create table credit
CREATE TABLE Credit (
    Credit_ID INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID INT,
    Credit_Limit DECIMAL(12,2),
    Revolving_Balance DECIMAL(12,2),
    Available_Credit DECIMAL(12,2),
    Credit_Utilization_Ratio DECIMAL(5,3),

    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID)
);


-- create table Transactions
CREATE TABLE Transactions (
    Transaction_ID INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID INT,
    Spending_Change_Q4_Q1 DECIMAL(6,3),
    Total_Transaction_Amount DECIMAL(12,2),
    Total_Transaction_Count INT,
    Transaction_Count_Change_Q4_Q1 DECIMAL(6,3),

    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID)
);

INSERT INTO Customer (
    Customer_ID,
    Churn_Status,
    Age,
    Gender,
    Num_Dependents,
    Education_Level,
    Marital_Status
)
SELECT TOP 100
    Customer_ID,
    Churn_Status,
    Age,
    Gender,
    Num_Dependents,
    Education_Level,
    Marital_Status
FROM [RawData Sheet];

-- fill of the Account Table
INSERT INTO Account (
    Customer_ID,
    Income_Range,
    Card_Type,
    Tenure_Months,
    Num_Bank_Products,
    Inactive_Months_Last_Year,
    Customer_Service_Calls
)
SELECT TOP 100
    Customer_ID,
    Income_Range,
    Card_Type,
    Tenure_Months,
    Num_Bank_Products,
    Inactive_Months_Last_Year,
    Customer_Service_Calls
FROM [RawData Sheet];

-- fill of the Credit table
INSERT INTO Credit (
    Customer_ID,
    Credit_Limit,
    Revolving_Balance,
    Available_Credit,
    Credit_Utilization_Ratio
)
SELECT TOP 100
    Customer_ID,
    Credit_Limit,
    Revolving_Balance,
    Available_Credit,
    Credit_Utilization_Ratio
FROM [RawData Sheet];

-- fill of the Transactions table
INSERT INTO Transactions(
    Customer_ID,
    Spending_Change_Q4_Q1,
    Total_Transaction_Amount,
    Total_Transaction_Count,
    Transaction_Count_Change_Q4_Q1
)
SELECT TOP 100
    Customer_ID,
    Spending_Change_Q4_Q1,
    Total_Transaction_Amount,
    Total_Transaction_Count,
    Transaction_Count_Change_Q4_Q1
FROM [RawData Sheet]; 

SELECT COUNT(*) FROM Customer;
SELECT COUNT(*) FROM Account;
SELECT COUNT(*) FROM Credit;
SELECT COUNT(*) FROM Transactions;

-- 2) Average Age of Customers
SELECT
AVG(Age) AS Average_Age
FROM Customer;

-- 3) Average Credit Card Utilization Ratio
SELECT 
AVG(Credit_Utilization_Ratio) AS Avg_Utilization
FROM Credit;

-- 5) Distribution of Card Types
SELECT Card_Type,
COUNT(*) AS Card_Count
FROM Account
GROUP BY Card_Type;

-- 7) Relationship Between Credit Limit and Revolving Balance
SELECT Customer_ID,Credit_Limit, Revolving_Balance
FROM Credit;

-- 8) Average Customer Service Calls per Churned User
SELECT
AVG(A.Customer_Service_Calls) AS Avg_Service_Calls
FROM Customer C
JOIN Account A
ON C.Customer_ID = A.Customer_ID
WHERE C.Churn_Status='Attrited Customer';

-- 9) Average Inactive Months per User
SELECT
AVG(Inactive_Months_Last_Year) AS Avg_Inactive_Months
FROM Account;

-- 11) Correlation Between Credit Limit and Available Credit
SELECT Credit_Limit, Available_Credit
FROM Credit;

-- 12) Card Type With Highest Spending
SELECT
A.Card_Type,
SUM(T.Total_Transaction_Amount) AS Total_Spending
FROM Account A

JOIN Transactions T
ON A.Customer_ID = T.Customer_ID

GROUP BY A.Card_Type
ORDER BY Total_Spending DESC;

-- 13) Top 5 Spenders
SELECT TOP 5 Customer_ID,
SUM(Total_Transaction_Amount) AS Total_Spending
FROM Transactions
GROUP BY Customer_ID
ORDER BY Total_Spending DESC;

