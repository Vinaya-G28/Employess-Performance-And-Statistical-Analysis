CREATE DATABASE hr_analytics;
USE hr_analytics;

CREATE TABLE hr_performance (
	employeenumber INT,
    age INT,
    department VARCHAR(50),
    jobrole VARCHAR(50),
    monthlyincome INT,
    performancerating INT,
    jobsatisfaction INT,
    environmentsatisfaction INT,
    relationshipsatisfaction INT,
    worklifebalance INT,
    trainingtimeslastyear INT,
    yearsatcompany INT,
    yearsincurrentrole INT,
    yearssincelastpromotion INT,
    yearswithcurrmanager INT,
    percentsalaryhike INT,
    overtime VARCHAR(5),
    gender VARCHAR(10),
    maritalstatus VARCHAR(20)
);

-- Q1: Average performance rating by department
SELECT department, ROUND(AVG(performancerating),2) AS avg_perf
FROM hr_performance GROUP BY department ORDER BY avg_perf DESC;

-- Q2: Average job satisfaction by department
SELECT department, ROUND(AVG(jobsatisfaction),2) AS avg_satisfaction
FROM hr_performance GROUP BY department ORDER BY avg_satisfaction DESC;

-- Q3: Average work-life balance by department
SELECT department, ROUND(AVG(worklifebalance),2) AS avg_wlb
FROM hr_performance GROUP BY department ORDER BY avg_wlb DESC; 

-- Q4: Headcount by department
SELECT department, COUNT(*) AS employee_count
FROM hr_performance GROUP BY department ORDER BY employee_count DESC;

-- Q5: Average years since last promotion by department
SELECT department, ROUND(AVG(yearssincelastpromotion),2) AS avg_years_no_promo
FROM hr_performance GROUP BY department ORDER BY avg_years_no_promo DESC;

-- Q6: Average income by job role
SELECT jobrole, ROUND(AVG(monthlyincome),0) AS avg_income
FROM hr_performance GROUP BY jobrole ORDER BY avg_income DESC;

-- Q7: Top 5 highest-paid roles with avg performance
SELECT jobrole, ROUND(AVG(monthlyincome),0) AS avg_income,
       ROUND(AVG(performancerating),2) AS avg_perf
FROM hr_performance GROUP BY jobrole ORDER BY avg_income DESC LIMIT 5;

-- Q8: Average training sessions by job role
SELECT jobrole, ROUND(AVG(trainingtimeslastyear),2) AS avg_training
FROM hr_performance GROUP BY jobrole ORDER BY avg_training DESC;

-- Q9: Average tenure (years at company) by job role
SELECT jobrole, ROUND(AVG(yearsatcompany),2) AS avg_tenure
FROM hr_performance GROUP BY jobrole ORDER BY avg_tenure DESC;

-- Q10: Average salary hike % by performance rating
SELECT  performancerating, ROUND(AVG(percentsalaryhike),2) AS avg_hike
FROM hr_performance GROUP BY performancerating ORDER BY avg_hike;

-- Q11: Average income by performance rating
SELECT  performancerating, ROUND(AVG(monthlyincome),0) AS avg_income
FROM hr_performance GROUP BY performancerating ORDER BY avg_income DESC;

-- Q12: Gender-based income comparison within the same job level
SELECT jobrole, gender, ROUND(AVG(monthlyincome),0) AS avg_income
FROM hr_performance GROUP BY jobrole, gender ORDER BY avg_income DESC;

-- Q13: Employees with low satisfaction but high tenure (retention risk)
SELECT employeenumber, department, jobrole, yearsatcompany, jobsatisfaction
FROM hr_performance
WHERE jobsatisfaction <= 2 AND yearsatcompany > 5;



-- Q16: Average performance rating by training session count
SELECT trainingtimeslastyear, ROUND(AVG(performancerating),2) AS avg_perf
FROM hr_performance GROUP BY trainingtimeslastyear ORDER BY trainingtimeslastyear;

-- Q17: Work-life balance distribution by overtime status
SELECT overtime, worklifebalance, COUNT(*) AS employee_count
FROM hr_performance GROUP BY overtime, worklifebalance
ORDER BY overtime, worklifebalance;

-- Q18: Departments ranked by % of employees with high work-life balance (4)
SELECT department,
       ROUND(SUM(CASE WHEN worklifebalance = 4 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS pct_high_wlb
FROM hr_performance GROUP BY department ORDER BY pct_high_wlb DESC;


-- Q19: Average satisfaction by marital status
SELECT maritalstatus, ROUND(AVG(jobsatisfaction),2) AS avg_satisfaction
FROM hr_performance GROUP BY maritalstatus ORDER BY avg_satisfaction DESC;

-- Q20: Average performance by age group
SELECT
  CASE
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 40 THEN '30-40'
    WHEN age BETWEEN 41 AND 50 THEN '41-50'
    ELSE 'Above 50'
  END AS age_group,
  ROUND(AVG(performancerating),2) AS avg_perf
FROM hr_performance GROUP BY age_group ORDER BY age_group;

-- Q21: Top 10 employees by tenure and satisfaction combined
SELECT employeenumber, department, jobrole, yearsatcompany, jobsatisfaction
FROM hr_performance
ORDER BY yearsatcompany DESC, jobsatisfaction DESC LIMIT 10;
