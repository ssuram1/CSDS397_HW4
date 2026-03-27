SELECT 
    p.support_rating,
    AVG(e.salary) AS avg_salary,
    COUNT(*) AS employee_count
FROM {{ ref('stg_employees') }} e
JOIN {{ ref('stg_performance') }} p 
    ON e.employee_id = p.employee_id
JOIN {{ ref('stg_departments') }} d 
    ON e.department_id = d.department_id
WHERE d.department_name = 'Support'
GROUP BY p.support_rating
ORDER BY p.support_rating