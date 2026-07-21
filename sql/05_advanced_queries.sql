-- Advanced queries: window functions and CTEs

-- Rank departments by attrition rate using a CTE + window function
WITH dept_attrition AS (
    SELECT
        o.department_name,
        COUNT(e.employee_id) AS total_employees,
        SUM(CASE WHEN e.employment_status = 'Terminated' THEN 1 ELSE 0 END) AS terminated
    FROM employees e
    JOIN organization o ON e.department_id = o.department_id
    GROUP BY o.department_name
)
SELECT
    department_name,
    total_employees,
    terminated,
    ROUND(terminated * 100.0 / total_employees, 2) AS attrition_rate_pct,
    RANK() OVER (ORDER BY (terminated * 1.0 / total_employees) DESC) AS attrition_rank
FROM dept_attrition
ORDER BY attrition_rank;

-- Rank employees by salary within their own department
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    o.department_name,
    c.base_salary_inr,
    RANK() OVER (PARTITION BY o.department_name ORDER BY c.base_salary_inr DESC) AS salary_rank_in_dept
FROM employees e
JOIN organization o ON e.department_id = o.department_id
JOIN compensation c ON e.employee_id = c.employee_id
WHERE e.employment_status = 'Active'
ORDER BY o.department_name, salary_rank_in_dept;

-- Running total of hires over time (using a window function)
SELECT
    hire_date,
    COUNT(*) AS hires_on_date,
    SUM(COUNT(*)) OVER (ORDER BY hire_date) AS running_total_hires
FROM employees
GROUP BY hire_date
ORDER BY hire_date;
