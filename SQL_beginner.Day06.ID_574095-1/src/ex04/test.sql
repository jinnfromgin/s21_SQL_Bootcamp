SELECT count(*)
FROM pg_constraint
WHERE conname IN ('ch_nn_person_id','ch_nn_pizzeria_id','ch_nn_discount','ch_range_discount');

select column_default::integer = 0
from information_schema.columns
where column_name = 'discount' and table_name = 'person_discounts'