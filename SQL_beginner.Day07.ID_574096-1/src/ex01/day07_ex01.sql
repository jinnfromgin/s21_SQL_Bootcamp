SELECT person.name, COUNT(person.name) AS visits_count
FROM person_visits
JOIN person ON person_visits.person_id = person.id
GROUP BY person.name
ORDER BY visits_count DESC, person.name
LIMIT 4;