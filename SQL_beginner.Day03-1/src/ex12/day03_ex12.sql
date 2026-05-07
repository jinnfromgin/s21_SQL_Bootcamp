INSERT INTO person_order(id, person_id, menu_id, order_date)
SELECT (SELECT max(id) FROM person_order) + person_count AS id,
    p.id AS person_id,
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza') AS menu_id,
    '2022-02-25' AS order_date
FROM person p
JOIN generate_series(1, (SELECT COUNT(*) FROM person)) AS person_count ON p.id = person_count;