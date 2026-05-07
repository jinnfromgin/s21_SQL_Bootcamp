SELECT name
from pizzeria
where pizzeria.id NOT IN (SELECT pizzeria_id from person_visits);

SELECT name
from pizzeria
where not exists (SELECT pizzeria_id from person_visits where person_visits.pizzeria_id = pizzeria.id);