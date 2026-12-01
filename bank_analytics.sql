CREATE DATABASE bank_analytics_2;

USE bank_analytics_2;


LOAD DATA LOCAL INFILE 'D:/DA-P1410-Bank analytics/DA-P1410-Bank analytics/for SQL.csv'
INTO TABLE bank_analytics_2.combine_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


SELECT COUNT(*) FROM combine_data;


-- KPI_1
--  Year-wise Loan Amount

SELECT
    YEAR(STR_TO_DATE(issue_d, '%e/%c/%Y')) AS issue_year,
    SUM(loan_amnt) AS total_loan_amount
FROM combine_data
WHERE issue_d IS NOT NULL
GROUP BY YEAR(STR_TO_DATE(issue_d, '%e/%c/%Y'))
ORDER BY issue_year;









-- KPI_2
-- Grade & Sub-grade Wise Revolving Balance

SELECT
    grade,
    sub_grade,
    SUM(`Finance_2.revol_bal`) AS total_revolving_balance
FROM combine_data
GROUP BY grade, sub_grade
ORDER BY grade, sub_grade;



-- KPI: Total Revolving Balance
SELECT
    SUM(`Finance_2.revol_bal`) AS total_revolving_balance
FROM combine_data;








-- KPI_3

-- Total Payment for Verified Status Vs Total Payment for Non Verified Status


SELECT
    CASE
        WHEN verification_status = 'Verified'
            THEN 'Verified'
        ELSE 'Non-Verified'
    END AS verification_group,
    
    SUM(`Finance_2.total_pymnt`) AS total_payment

FROM combine_data

GROUP BY
    CASE
        WHEN verification_status = 'Verified'
            THEN 'Verified'
        ELSE 'Non-Verified'
    END

ORDER BY total_payment DESC;











-- KPI_4
-- State wise and last_credit_pull_d wise loan status

SELECT
    addr_state AS state,
    YEAR(STR_TO_DATE(`Finance_2.last_credit_pull_d`, '%e/%c/%Y')) AS credit_pull_year,
    loan_status,
    COUNT(*) AS total_loans

FROM combine_data

WHERE `Finance_2.last_credit_pull_d` IS NOT NULL
  AND STR_TO_DATE(`Finance_2.last_credit_pull_d`, '%e/%c/%Y') IS NOT NULL

GROUP BY
    addr_state,
    YEAR(STR_TO_DATE(`Finance_2.last_credit_pull_d`, '%e/%c/%Y')),
    loan_status

ORDER BY
    state,
    credit_pull_year,
    loan_status;
    
    
    
    
    
    
    
    
    
    
    
    
    
-- KPI_5
-- Home Ownership Wise Last Payment Date

SELECT
    home_ownership,
    YEAR(STR_TO_DATE(`Finance_2.last_pymnt_d`, '%e/%c/%Y')) AS last_payment_year,
    COUNT(*) AS total_loans

FROM combine_data

WHERE `Finance_2.last_pymnt_d` IS NOT NULL
  AND STR_TO_DATE(`Finance_2.last_pymnt_d`, '%e/%c/%Y') IS NOT NULL

GROUP BY
    home_ownership,
    YEAR(STR_TO_DATE(`Finance_2.last_pymnt_d`, '%e/%c/%Y'))

ORDER BY
    home_ownership,
    last_payment_year;