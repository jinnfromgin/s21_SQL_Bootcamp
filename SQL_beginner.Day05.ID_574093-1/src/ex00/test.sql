select *
from pg_indexes
where indexname in (
        'idx_menu_pizzeria_id',
        'idx_person_order_person_id',
        'idx_person_order_menu_id',
        'idx_person_visits_person_id',
        'idx_person_visits_pizzeria_id'
    )