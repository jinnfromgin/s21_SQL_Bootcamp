SELECT address,
    ROUND((MAX(age) - MIN(age::numeric) / MAX(age::numeric)), 2) AS formula,
    ROUND(AVG(age), 2) AS average,
    -- Если игнорировать условие задачи, но подгонять под вывод
    -- TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM TO_CHAR(ROUND((MAX(age) - MIN(age::numeric) / MAX(age::numeric)), 2), 'FM9999999990.99'))) AS formula,
    -- TRIM(TRAILING '.' FROM TRIM(TRAILING '0' FROM TO_CHAR(ROUND(AVG(age), 2), 'FM9999999990.99'))) AS average,
    ROUND((MAX(age) - MIN(age::numeric) / MAX(age::numeric)), 2) > ROUND(AVG(age), 2) AS compairson
FROM person
GROUP BY address
order by address;