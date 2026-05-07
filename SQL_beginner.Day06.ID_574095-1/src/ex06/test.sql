SELECT count(*), 
    max("start_value") = 1,
    max("last_value") > 5
FROM pg_sequences
WHERE sequencename = 'seq_person_discounts';