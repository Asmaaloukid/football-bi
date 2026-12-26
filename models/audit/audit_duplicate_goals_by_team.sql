
WITH affected_matches AS (
    SELECT DISTINCT
        date,
        home_team,
        away_team
    FROM {{ ref('audit_goal_duplicate_details') }}
),

goal_counts AS (
    SELECT
        g.date,
        g.home_team,
        g.away_team,
        g.team,
        COUNT(*) AS recorded_goal_rows,
        SUM(
            CASE WHEN g.own_goal THEN 1 ELSE 0 END
        ) AS own_goal_rows
    FROM {{ source('raw', 'goalscorers') }} g
    INNER JOIN affected_matches a
        ON g.date = a.date
        AND g.home_team = a.home_team
        AND g.away_team = a.away_team
    GROUP BY
        g.date,
        g.home_team,
        g.away_team,
        g.team
)

SELECT
    g.date,
    g.home_team,
    g.away_team,
    g.team AS goal_team,
    TRY_CAST(r.home_score AS INTEGER) AS home_score,
    TRY_CAST(r.away_score AS INTEGER) AS away_score,
    CASE
        WHEN g.team = g.home_team THEN CAST(r.home_score AS INTEGER)
        WHEN g.team = g.away_team THEN CAST(r.away_score AS INTEGER)
        ELSE NULL
    END AS expected_goals_for_team,
    g.recorded_goal_rows,
    g.own_goal_rows
FROM goal_counts g
INNER JOIN {{ source('raw', 'results') }} r
    ON g.date = r.date
    AND g.home_team = r.home_team
    AND g.away_team = r.away_team
ORDER BY g.date, g.team
