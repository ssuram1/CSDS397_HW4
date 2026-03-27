SELECT 
    d.department_name,
    AVG(e.salary) AS avg_salary,
    COUNT(*) AS employee_count
FROM {{ ref('stg_employees') }} e
JOIN {{ ref('stg_departments') }} d
    ON e.department_id = d.department_id
GROUP BY d.department_name