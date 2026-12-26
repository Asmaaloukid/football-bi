WITH shootouts AS (
    SELECT *
    FROM {{ ref('int_shootouts') }}
),

enriched AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                match_date,
                home_team,
                away_team,
                winner,
                first_shooter
        ) AS shootout_id,
        *
    FROM shootouts
),

matches_with_names AS (
    SELECT
        fm.match_id,
        d.full_date AS match_date,
        ht.team_name AS home_team,
        away.team_name AS away_team
    FROM {{ ref('fact_match') }} fm
    LEFT JOIN {{ ref('dim_date') }} d
        ON fm.date_id = d.date_id
    LEFT JOIN {{ ref('dim_team') }} ht
        ON fm.home_team_id = ht.team_id
    LEFT JOIN {{ ref('dim_team') }} away
        ON fm.away_team_id = away.team_id
)

SELECT
    s.shootout_id,
    m.match_id,
    d.date_id,
    winner.team_id AS winner_team_id,
    first_team.team_id AS first_shooter_team_id,
    CASE
        WHEN m.match_id IS NOT NULL THEN TRUE
        ELSE FALSE
    END AS has_match

FROM enriched s

LEFT JOIN matches_with_names m
    ON s.match_date = m.match_date
    AND s.home_team = m.home_team
    AND s.away_team = m.away_team

LEFT JOIN {{ ref('dim_date') }} d
    ON s.match_date = d.full_date

LEFT JOIN {{ ref('dim_team') }} winner
    ON s.winner = winner.team_name

LEFT JOIN {{ ref('dim_team') }} first_team
    ON s.first_shooter = first_team.team_name