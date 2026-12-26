
WITH source AS (
    SELECT *
    FROM {{ source('raw', 'goalscorers') }}
),

cleaned AS (
    SELECT
        CAST(date AS DATE) AS match_date,
        TRIM(home_team) AS home_team,
        TRIM(away_team) AS away_team,
        TRIM(team) AS goal_team,

        NULLIF(TRIM(scorer), 'NA') AS scorer,

        TRY_CAST(
            NULLIF(TRIM(minute), 'NA') AS INTEGER
        ) AS minute,

        COALESCE(
            TRY_CAST(own_goal AS BOOLEAN),
            FALSE
        ) AS own_goal,

        COALESCE(
            TRY_CAST(penalty AS BOOLEAN),
            FALSE
        ) AS penalty

    FROM source
)

SELECT *
FROM cleaned
