SELECT 
    c.country_name,
    AVG(e.salary) AS avg_salary,
    COUNT(*) AS employee_count
FROM {{ ref('stg_employees') }} e
JOIN {{ ref('stg_countries') }} c 
    ON e.country_id = c.country_id
GROUP BY c.country_name