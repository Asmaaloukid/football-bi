WITH tournaments AS (
    SELECT DISTINCT
        TRIM(tournament) AS tournament_name
    FROM {{ ref('int_results') }}
    WHERE tournament IS NOT NULL
      AND TRIM(tournament) <> ''
)

SELECT
    ROW_NUMBER() OVER (ORDER BY tournament_name) AS tournament_id,
    tournament_name,
    CASE
        WHEN tournament_name = 'Friendly' THEN 'Amical'
        ELSE 'Compétition'
    END AS tournament_type
FROM tournaments