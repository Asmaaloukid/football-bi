
WITH results_duplicates AS (
    SELECT COUNT(*) AS duplicate_groups
    FROM (
        SELECT *
        FROM {{ source('raw', 'results') }}
        GROUP BY ALL
        HAVING COUNT(*) > 1
    )
),

goalscorers_duplicates AS (
    SELECT COUNT(*) AS duplicate_groups
    FROM (
        SELECT *
        FROM {{ source('raw', 'goalscorers') }}
        GROUP BY ALL
        HAVING COUNT(*) > 1
    )
),

shootouts_duplicates AS (
    SELECT COUNT(*) AS duplicate_groups
    FROM (
        SELECT *
        FROM {{ source('raw', 'shootouts') }}
        GROUP BY ALL
        HAVING COUNT(*) > 1
    )
)

SELECT 'results' AS table_name, duplicate_groups
FROM results_duplicates

UNION ALL

SELECT 'goalscorers', duplicate_groups
FROM goalscorers_duplicates

UNION ALL

SELECT 'shootouts', duplicate_groups
FROM shootouts_duplicates
