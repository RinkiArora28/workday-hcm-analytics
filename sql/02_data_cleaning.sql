-- Data cleaning and preprocessing

-- Standardize date fields (ensure no blank strings where NULL is expected)
UPDATE employees SET termination_date = NULL WHERE termination_date = '';

-- Trim whitespace from text fields
UPDATE employees
SET first_name = TRIM(first_name),
    last_name = TRIM(last_name),
    job_title = TRIM(job_title),
    location = TRIM(location);

-- Flag any employees missing a department (data integrity check)
SELECT employee_id, first_name, last_name
FROM employees
WHERE department_id IS NULL OR department_id = '';
