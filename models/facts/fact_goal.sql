WITH goals AS (
    SELECT *
    FROM {{ ref('int_goalscorers') }}
),

enriched AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                match_date,
                home_team,
                away_team,
                goal_team,
                scorer,
                minute,
                own_goal,
                penalty
        ) AS goal_id,

        *
    FROM goals
)

SELECT
    g.goal_id,

    fm.match_id,
    d.date_id,
    tm.team_id AS goal_team_id,

    g.scorer,
    g.minute,
    g.own_goal,
    g.penalty

FROM enriched g

LEFT JOIN {{ ref('fact_match') }} fm
    ON g.match_date = (
        SELECT full_date
        FROM {{ ref('dim_date') }}
        WHERE date_id = fm.date_id
    )
   AND g.home_team = (
        SELECT team_name
        FROM {{ ref('dim_team') }}
        WHERE team_id = fm.home_team_id
    )
   AND g.away_team = (
        SELECT team_name
        FROM {{ ref('dim_team') }}
        WHERE team_id = fm.away_team_id
    )

LEFT JOIN {{ ref('dim_date') }} d
    ON g.match_date = d.full_date

LEFT JOIN {{ ref('dim_team') }} tm
    ON g.goal_team = tm.team_name