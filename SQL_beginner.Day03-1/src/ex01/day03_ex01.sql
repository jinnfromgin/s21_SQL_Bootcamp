SELECT id AS menu_id
FROM menu
WHERE NOT EXISTS (
    SELECT menu_id 
    FROM person_order 
    WHERE menu_id = menu.id
)
ORDER BY menu_id;


SELECT menu.id AS menu_id
FROM menu
EXCEPT
SELECT po.menu_id
FROM person_order po
ORDER BY menu_id;
