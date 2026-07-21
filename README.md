# Workday HCM Analytics

## Overview
This project simulates a Workday-style HCM (Human Capital Management) data model and uses SQL to analyze headcount, attrition, compensation, position management, and leave patterns. It's built around the same core objects Workday itself uses — Employee, Position, Organization, Compensation, and Absence — to demonstrate how business questions in an HR/Workday consulting context translate into structured SQL analysis.

## Dataset
Synthetic data generated to mirror Workday's HCM object model, covering 60 employees across 8 departments.

- `employees.csv` — employee records: hire/termination dates, department, job title, manager, location, status
- `organization.csv` — department hierarchy with parent departments and cost centers
- `positions.csv` — filled and vacant position tracking
- `compensation.csv` — base salary by employee
- `time_off.csv` — leave requests with type, dates, and approval status

## Tools Used
- SQL
- GitHub for version control

## Project Structure
## Key Business Questions Answered
1. What is the attrition rate by department?
2. Which departments have the most vacant (unfilled) positions?
3. What is the average compensation by department?
4. Which managers have the largest team size (span of control)?
5. What is the leave approval rate across the organization?

## Sample Query
```sql
WITH dept_attrition AS (
    SELECT o.department_name, COUNT(e.employee_id) AS total_employees,
           SUM(CASE WHEN e.employment_status = 'Terminated' THEN 1 ELSE 0 END) AS terminated
    FROM employees e
    JOIN organization o ON e.department_id = o.department_id
    GROUP BY o.department_name
)
SELECT department_name, ROUND(terminated * 100.0 / total_employees, 2) AS attrition_rate_pct,
       RANK() OVER (ORDER BY (terminated * 1.0 / total_employees) DESC) AS attrition_rank
FROM dept_attrition
ORDER BY attrition_rank;
```

## Key Insights
- Attrition and vacancy rates vary meaningfully across departments, highlighting where retention or hiring focus may be needed
- Compensation bands differ by department, useful for benchmarking pay equity
- Manager span of control varies widely, which can inform org design decisions
- Leave approval patterns show the balance of approved vs pending vs rejected requests

## Limitations
- Data is synthetically generated to mirror Workday's HCM structure, not sourced from a live Workday tenant
- Compensation reflects a simplified single base-salary model, not Workday's full compensation package structure (bonuses, allowances, grades)

## How to Run
1. Clone this repo
2. Run `sql/01_schema_creation.sql` to set up tables
3. Import the 5 CSV files into their respective tables
4. Run scripts 02–05 in order

## Author
Rinky Arora
