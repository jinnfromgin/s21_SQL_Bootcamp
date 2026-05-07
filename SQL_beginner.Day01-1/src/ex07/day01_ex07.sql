SELECT person_order.order_date, CONCAT(person.name, ' (age:', person.age, ')') as person_information
from person_order
INNER JOIN person on person_order.id = person.id
ORDER BY person_order, person_information;