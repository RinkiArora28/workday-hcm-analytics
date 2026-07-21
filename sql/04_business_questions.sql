-- Key business questions

-- 1. What is the attrition rate by department?
SELECT
    o.department_name,
    COUNT(e.employee_id) AS total_employees,
    SUM(CASE WHEN e.employment_status = 'Terminated' THEN 1 ELSE 0 END) AS terminated,
    ROUND(SUM(CASE WHEN e.employment_status = 'Terminated' THEN 1 ELSE 0 END) * 100.0 / COUNT(e.employee_id), 2) AS attrition_rate_pct
FROM employees e
JOIN organization o ON e.department_id = o.department_id
GROUP BY o.department_name
ORDER BY attrition_rate_pct DESC;

-- 2. Which departments have the most vacant positions (unfilled headcount)?
SELECT o.department_name, COUNT(p.position_id) AS vacant_positions
FROM positions p
JOIN organization o ON p.department_id = o.department_id
WHERE p.filled_status = 'Vacant'
GROUP BY o.department_name
ORDER BY vacant_positions DESC;

-- 3. What is the average compensation by department?
SELECT o.department_name, ROUND(AVG(c.base_salary_inr), 0) AS avg_salary_inr
FROM compensation c
JOIN employees e ON c.employee_id = e.employee_id
JOIN organization o ON e.department_id = o.department_id
WHERE e.employment_status = 'Active'
GROUP BY o.department_name
ORDER BY avg_salary_inr DESC;

-- 4. Which managers have the largest team size (span of control)?
SELECT manager_id, COUNT(*) AS team_size
FROM employees
WHERE employment_status = 'Active' AND manager_id IS NOT NULL AND manager_id != ''
GROUP BY manager_id
ORDER BY team_size DESC;

-- 5. What is the leave approval rate across the organization?
SELECT
    status,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM time_off), 2) AS pct_of_total
FROM time_off
GROUP BY status;
