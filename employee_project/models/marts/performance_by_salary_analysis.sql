SELECT 
    p.performance_rating,
    AVG(e.salary) AS avg_salary,
    COUNT(*) AS employee_count
FROM {{ ref('stg_employees') }} e
JOIN {{ ref('stg_performance') }} p 
    ON e.employee_id = p.employee_id
GROUP BY p.performance_rating
ORDER BY p.performance_rating