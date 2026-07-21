-- Table creation and schema setup for Workday-style HCM data model

CREATE TABLE organization (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    parent_department_id VARCHAR(10),
    cost_center VARCHAR(20)
);

CREATE TABLE employees (
    employee_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    termination_date DATE,
    department_id VARCHAR(10),
    job_title VARCHAR(100),
    manager_id VARCHAR(10),
    location VARCHAR(100),
    employment_status VARCHAR(20),
    FOREIGN KEY (department_id) REFERENCES organization(department_id)
);

CREATE TABLE positions (
    position_id VARCHAR(10) PRIMARY KEY,
    department_id VARCHAR(10),
    job_profile VARCHAR(100),
    filled_status VARCHAR(20),
    employee_id VARCHAR(10),
    FOREIGN KEY (department_id) REFERENCES organization(department_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE compensation (
    employee_id VARCHAR(10),
    base_salary_inr INT,
    currency VARCHAR(10),
    effective_date DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE time_off (
    employee_id VARCHAR(10),
    leave_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
