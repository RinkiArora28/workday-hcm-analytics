-- Exploratory queries

-- Total headcount (active employees)
SELECT COUNT(*) AS active_headcount
FROM employees
WHERE employment_status = 'Active';

-- Headcount by department
SELECT o.department_name, COUNT(e.employee_id) AS headcount
FROM employees e
JOIN organization o ON e.department_id = o.department_id
WHERE e.employment_status = 'Active'
GROUP BY o.department_name
ORDER BY headcount DESC;

-- Number of vacant vs filled positions
SELECT filled_status, COUNT(*) AS total
FROM positions
GROUP BY filled_status;

-- Distribution of job titles
SELECT job_title, COUNT(*) AS total
FROM employees
GROUP BY job_title
ORDER BY total DESC;

-- Average tenure (in days) of active employees
SELECT AVG(DATEDIFF(CURDATE(), hire_date)) AS avg_tenure_days
FROM employees
WHERE employment_status = 'Active';

-- Leave requests by status
SELECT status, COUNT(*) AS total
FROM time_off
GROUP BY status;
