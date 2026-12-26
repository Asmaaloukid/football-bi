
WITH shootouts AS (

    SELECT
        ROW_NUMBER() OVER () AS shootout_row_id,
        date,
        home_team,
        away_team
    FROM {{ source('raw', 'shootouts') }}

),

match_counts AS (

    SELECT
        s.shootout_row_id,
        COUNT(r.date) AS match_count

    FROM shootouts s

    LEFT JOIN {{ source('raw', 'results') }} r
        ON s.date = r.date
        AND s.home_team = r.home_team
        AND s.away_team = r.away_team

    GROUP BY s.shootout_row_id

)

SELECT
    COUNT(*) AS total_shootouts,

    SUM(CASE WHEN match_count = 0 THEN 1 ELSE 0 END)
        AS shootouts_without_match,

    SUM(CASE WHEN match_count = 1 THEN 1 ELSE 0 END)
        AS shootouts_with_one_match,

    SUM(CASE WHEN match_count > 1 THEN 1 ELSE 0 END)
        AS shootouts_with_multiple_matches

FROM match_counts
