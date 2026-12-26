
WITH source AS (
    SELECT *
    FROM {{ source('raw', 'shootouts') }}
),

cleaned AS (
    SELECT
        CAST(date AS DATE) AS match_date,
        TRIM(home_team) AS home_team,
        TRIM(away_team) AS away_team,
        NULLIF(TRIM(winner), 'NA') AS winner,
        NULLIF(TRIM(first_shooter), 'NA') AS first_shooter
    FROM source
)

SELECT *
FROM cleaned
