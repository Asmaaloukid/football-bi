
WITH goals AS (

    SELECT
        ROW_NUMBER() OVER () AS goal_row_id,
        date,
        home_team,
        away_team
    FROM {{ source('raw', 'goalscorers') }}

),

match_counts AS (

    SELECT
        g.goal_row_id,
        COUNT(r.date) AS match_count

    FROM goals g

    LEFT JOIN {{ source('raw', 'results') }} r
        ON g.date = r.date
        AND g.home_team = r.home_team
        AND g.away_team = r.away_team

    GROUP BY g.goal_row_id

)

SELECT
    COUNT(*) AS total_goal_rows,

    SUM(CASE
        WHEN match_count = 0 THEN 1
        ELSE 0
    END) AS goals_without_match,

    SUM(CASE
        WHEN match_count = 1 THEN 1
        ELSE 0
    END) AS goals_with_one_match,

    SUM(CASE
        WHEN match_count > 1 THEN 1
        ELSE 0
    END) AS goals_with_multiple_matches

FROM match_counts
