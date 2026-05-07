-- Актуальный курс валюты
WITH last_currency AS (
    SELECT 
        id,
        name,
        rate_to_usd AS last_rate_to_usd
    FROM (
        SELECT 
            id,
            name,
            rate_to_usd,
            -- rn 1 самая свежая запись по updated
            ROW_NUMBER() OVER (PARTITION BY id ORDER BY updated DESC) as rn
        FROM currency
    ) history -- для возможности внутри подзапроса
    WHERE history.rn = 1
),
balance_all AS (
    SELECT 
        user_id,
        type,
        currency_id,
        SUM(money) AS volume
    FROM balance
    GROUP BY user_id, type, currency_id
)
SELECT 
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    ba.type,
    ba.volume,
    COALESCE(lc.name, 'not defined') AS currency_name,
    COALESCE(lc.last_rate_to_usd, 1) AS last_rate_to_usd,
    ba.volume * COALESCE(lc.last_rate_to_usd, 1) AS total_volume_in_usd
FROM balance_all ba
-- Без "" досупа к таб user нет
LEFT JOIN "user" u ON u.id = ba.user_id
LEFT JOIN last_currency lc ON lc.id = ba.currency_id
ORDER BY name DESC, lastname, type;