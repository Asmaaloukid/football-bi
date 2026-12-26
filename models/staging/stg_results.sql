
WITH source AS (
    SELECT *
    FROM {{ source('raw', 'results') }}
),

cleaned AS (
    SELECT
        CAST(date AS DATE) AS match_date,
        TRIM(home_team) AS home_team,
        TRIM(away_team) AS away_team,
        TRY_CAST(home_score AS INTEGER) AS home_score,
        TRY_CAST(away_score AS INTEGER) AS away_score,
        TRIM(tournament) AS tournament,
        TRIM(city) AS city,
        TRIM(country) AS host_country,
        COALESCE(
            TRY_CAST(neutral AS BOOLEAN),
            FALSE
        ) AS neutral
    FROM source
)

SELECT *
FROM cleaned
