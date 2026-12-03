-- USE bankloan
-- SHOW TABLES;
-- DESCRIBE loans;
SELECT * FROM financial_loan;

-- 1.TOTAL NUMBER OF APPLICATIONS IN THE DATA
-- SELECT COUNT(id) AS Total_loan_Applications FROM financial_loan;

-- **MONTH-TO-DATE LOAN APPLICATION
SELECT Count(id) AS MonthtoDate_Loan_Application FROM financial_loan 
WHERE Month(str_to_date(issue_date,'%d-%m-%Y'))=12;

-- **PREVIOUS_MONTH-TO-DATE LOAN APPLICATION
 -- SELECT COUNT(id) AS Previous_MonthtoDate_Total_Applications 
 -- FROM financial_loan
--  WHERE MONTH(str_to_date(issue_date,'%d-%m-%Y'))=11 
-- AND YEAR(str_to_date(issue_date,'%d-%m-%Y'))=2021;
 
 
 -- 2.TOTAL FUNDED AMOUNT
 -- SELECT SUM(loan_amount) AS Total_Funded_Amount 
--  FROM financial_loan;
 
 -- **MONTH TO DATE FUNDED AMOUNT
--  SELECT SUM(loan_amount) AS MTD_Total_Funded_Amount 
--  FROM financial_loan
--  WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%Y'))=12 
-- AND YEAR(STR_TO_DATE(issue_date, '%d-%m-%Y'))=2021;

-- **Previous_monthtodate_funded_amount
-- SELECT SUM(loan_amount) AS PMTD_Total_Funded_Amount 
--  FROM financial_loan
--  WHERE MONTH(STR_TO_DATE(issue_date,'%d-%m-%Y'))=11
-- AND YEAR(STR_TO_DATE(issue_date, '%d-%m-%Y'))=2021;

-- 3.TOTAL AMOUNT RECEIVED
-- SELECT SUM(total_payment) AS Total_Amount_Received FROM financial_loan;

-- **MONTH TO DATE TOTAL AMOUNT RECEIVED
-- SELECT SUM(total_payment) AS MTD_TOTAL_PAYMENT_RECEIVED 
-- FROM financial_loan
-- WHERE Month(STR_TO_DATE(issue_date,'%d-%m-%Y'))=12
-- AND YEAR(STR_TO_DATE(issue_date,'%d-%m-%Y'))=2021;

-- 4.AVERAGE INTEREST RATE
-- SELECT ROUND(AVG(int_rate),4)*100 AS AVG_INTEREST_RATE FROM financial_loan;

-- **MONTH TO DATE AVG INTEREST RATE
-- SELECT ROUND(AVG(int_rate),4)*100 AS MTD_AVG_INTEREST_RATE 
-- FROM financial_loan
-- WHERE Month(str_to_date(issue_date,'%d-%m-%Y'))=12
-- AND YEAR(STR_TO_DATE(issue_date, '%d-%m-%Y')) = 2021;

-- **PREVIOUS MONTH TO DATE AVG INTEREST RATE
-- SELECT ROUND(AVG(int_rate),4)*100 AS PMTD_AVG_INTEREST_RATE 
-- FROM financial_loan
-- WHERE Month(str_to_date(issue_date,'%d-%m-%Y'))=11
-- AND YEAR(STR_TO_DATE(issue_date, '%d-%m-%Y')) = 2021;

-- 5.AVERAGE DEBT TO INCOME RATIO(DTI)
-- SELECT ROUND(AVG(dti),4)*100 AS AVG_DTI
-- FROM financial_loan;

-- **MONTH TO DATE AVERAGE DEBT TO INCOME(DTI) USE TO CHECK WHETHER THE PERSON IS APPLICABLE FOR BANK LOAN OR NOT
-- SELECT ROUND(AVG(dti),4)*100 AS AVG_DTI
-- FROM financial_loan
-- WHERE Month(str_to_date(issue_date,'%d-%m-%Y'))=12
-- AND Year(str_to_date(issue_date,'%d-%m-%Y'))=2021;

-- **PREVIOUS MONTH TO DATE AVERAGE DEBT TO INCOME(DTI) 
-- SELECT ROUND(AVG(dti),4)*100 AS AVG_DTI
-- FROM financial_loan
-- WHERE Month(str_to_date(issue_date,'%d-%m-%Y'))=11
-- AND Year(str_to_date(issue_date,'%d-%m-%Y'))=2021;


-- KPI- GOOD LOAN-FULLY PAID,CURRENT AND BAD LOAN-CHARGED OFF
-- GOOD LOAN APPLICATION PERCENTAGE
-- SELECT
--       (COUNT(CASE WHEN loan_status='Fully Paid' OR loan_status='Current' THEN id END)*100.0)
--       / COUNT(id) AS GOOD_LOAN_APPLICATION_PERCENTAGE
-- FROM financial_loan;

-- **TOTAL NO. OF GOOD LOANS APPLICATION
-- SELECT COUNT(id) AS Good_loan_application
-- FROM financial_loan
-- WHERE loan_status ='Fully Paid'OR loan_status='Current';


-- TOTAL NO. OF GOOD LOANS FUNDED AMOUNT
-- SELECT SUM(loan_amount) AS good_loan_funded_amount
-- FROM financial_loan
-- WHERE loan_status ='Fully Paid'OR loan_status='Current';

-- GOOD LOAN TOTAL RECEIVE AMOUNT
-- SELECT SUM(total_payment)AS good_loan_total_receive_amount
-- FROM financial_loan
-- WHERE loan_status='Fully Paid'OR loan_status='Current';


-- BAD LOAN KPI
-- BAD LOAN APPLICATION PERCENTAGE
-- SELECT (COUNT(CASE WHEN loan_status='Charged off' THEN id END)*100)
-- / Count(id) AS BAD_LOAN_APPLICATION_PERCENTAGE 
-- FROM financial_loan;

-- BAD LOAN APPLICATION
-- SELECT COUNT(id) as BAD_LOAN_APPLICATION 
-- FROM financial_loan
-- WHERE loan_status='Charged off';

-- BAD LOAN FUNDED AMOUNT
-- SELECT SUM(loan_amount) as BAD_LOAN_FUNDED_AMOUNT
-- FROM financial_loan
-- WHERE loan_status='Charged off';

-- BAD LOAN TOTAL RECEIVED AMOUNT
-- SELECT SUM(total_payment) as BAD_LOAN_TOTAL_RECEIVED_AMOUNT
-- FROM financial_loan
-- WHERE loan_status='Charged off';


-- LOAN STATUS GRID VIEW
-- SELECT 
--       loan_status,
-- 	  COUNT(id) AS Total_loan_Applications,
-- 	  SUM(total_payment) AS Total_Amount_Received,
-- 	  SUM(loan_amount) AS Total_Funded_Amount,
--       SUM(CASE
--               WHEN Month(str_to_date(issue_date,'%d-%m-%Y'))=12
--               AND Year(str_to_date(issue_date,'%d-%m-%Y'))=2021
--               THEN loan_amount END)
-- 	  AS MonthToDate_Funded_Amount,
--       SUM(CASE 
-- 			  WHEN Month(str_to_date(issue_date,'%d-%m-%Y'))=12
--               AND YEAR(str_to_date(issue_date,'%d-%m-%Y'))=2021
--               THEN total_payment END) AS MonthToDate_Amount_Received,
--       AVG(int_rate*100) AS Interest_Rate,
--       AVG(dti*100) AS DTI
-- FROM financial_loan
-- GROUP BY loan_status;


-- MONTHTODATE_FUNDED_AMOUNT AND MONTHTODATE_AMOUNT_RECEIVED
-- SELECT 
-- loan_status,
-- SUM(loan_amount) AS MTD_TOTAL_FUNDED_AMOUNT,
-- SUM(total_payment) AS MTD_TOTAL_AMOUNT
-- FROM financial_loan
-- WHERE MONTH(str_to_date(issue_date,'%d-%m-%Y'))=12
-- AND Year(str_to_date(issue_date,'%d-%m-%Y'))=2021
-- GROUP BY loan_status;



-- DASHBOARD-2
-- MONTHLY TRENDS BY ISSUE DATE(LINE CHART)
-- SELECT
-- 	 MONTH(STR_TO_DATE(issue_date,'%d-%m-%Y'))AS Month_Number,
--      MONTHNAME(STR_TO_DATE(issue_date,'%d-%m-%Y')) AS Month_Name,
--      COUNT(id) AS Total_loan_Application,
--        SUM(loan_amount) AS Total_funded_Amount,
--      SUM(total_payment) AS Total_Received_Amount
--      FROM financial_loan
--      -- WHERE issue_date IS NOT NULL AND issue_date !=''
--      GROUP BY 
--      Month_Number, Month_Name
--      ORDER BY 
--      Month_Number;

-- Regional Analysis by State (Filled Map)
-- SELECT 
-- address_state,
-- Count(id) AS Total_loan_Application,
-- SUM(loan_amount) AS Total_Funded_Amount,
-- SUM(total_payment) AS Total_Application_Received
-- FROM financial_loan
-- GROUP BY address_state
-- ORDER BY address_state;

-- LOAN TERM ANALYSIS(DONUT CHART)
-- SELECT
-- term,
-- Count(id) AS TOTAL_LOAN_APPLICATION,
-- SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
-- SUM(total_payment) AS TOTAL_PAYMENT_RECEIVED
-- FROM financial_loan
-- GROUP BY term
-- ORDER BY term; 

-- EMPLOYEE LENGTH ANALYSIS(BAR CHART)
-- SELECT
-- emp_length,
-- COUNT(id) AS TOTAL_LOAN_APPLICATION,
-- SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
-- SUM(total_payment) AS TOTAL_PAYMENT_RECEIVED
-- FROM financial_loan
-- GROUP BY emp_length
-- ORDER BY emp_length;

-- LOAN PURPOSE BREAKDOWN(BAR CHART)
-- SELECT
-- purpose AS PURPOSE,
-- COUNT(id) AS TOTAL_LOAN_APPLICATION,
-- SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
-- SUM(total_payment) AS TOTAL_PAYMENT_RECEIVED
-- FROM financial_loan
-- GROUP BY purpose
-- ORDER BY purpose;

-- HOME OWNERSHIP ANALYSIS(TREE MAP)
-- SELECT
-- home_ownership AS HOME_OWNERSHIP,
-- COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
-- SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT,
-- SUM(total_payment) AS TOTAL_PAYMENT_RECEIVED
-- FROM financial_loan
-- GROUP BY home_ownership
-- ORDER BY SUM(loan_amount) DESC;