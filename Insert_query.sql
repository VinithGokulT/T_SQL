CREATE TABLE t_sql_banking_stage (
    ID VARCHAR(50),
    Age VARCHAR(50),
    Experience VARCHAR(50),
    Income VARCHAR(50),
    ZIP_Code VARCHAR(50),
    Family VARCHAR(50),
    CCAvg VARCHAR(50),
    Education VARCHAR(50),
    Mortgage VARCHAR(50),
    Personal_Loan VARCHAR(50),
    Securities_Account VARCHAR(50),
    CD_Account VARCHAR(50),
    Online VARCHAR(50),
    CreditCard VARCHAR(50)
);



BULK INSERT t_sql_banking_stage
FROM 'C:\Users\vinit\.cache\kagglehub\datasets\ahmadrafiee\bank-personal-loan\versions\1\Bank_Personal_Loan_Modelling(1).csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0A',
    CODEPAGE = '65001',
    TABLOCK
);

CREATE TABLE t_sql_banking1(
    id int primary key,
    age int,
    experience int,
    income int,
    zip_code int,
    family int,
	CCAvg  float,
    education int,
    mortgage int,
    personal_loan int,
    securities_account int ,
    cd_account int,
    online int,
    creditcard int
);

INSERT INTO t_sql_banking1 
SELECT
    try_CAST(ID AS INT),
    try_CAST(Age AS INT),
    try_CAST(Experience AS INT),
    try_CAST(Income AS INT),
    try_CAST(ZIP_Code AS INT),
    try_CAST(Family AS INT),
    try_CAST(CCAvg AS DECIMAL(10,2)),
    try_CAST(Education AS INT),
    try_CAST(Mortgage AS INT),
    try_CAST(Personal_Loan AS INT),
    try_CAST(Securities_Account AS INT),
    try_CAST(CD_Account AS INT),
    try_CAST(Online AS INT),
    try_CAST(CreditCard AS INT)
FROM t_sql_banking_stage;

