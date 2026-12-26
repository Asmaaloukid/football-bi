WITH matches AS (
    SELECT *
    FROM {{ ref('int_results') }}
),

enriched AS (
    SELECT
        ROW_NUMBER() OVER (
            ORDER BY
                match_date,
                home_team,
                away_team,
                tournament,
                city,
                host_country,
                home_score,
                away_score
        ) AS match_id,

        match_date,
        home_team,
        away_team,
        home_score,
        away_score,
        tournament,
        city,
        host_country,
        neutral

    FROM matches
)

SELECT
    m.match_id,

    d.date_id,
    ht.team_id AS home_team_id,
away.team_id AS away_team_id,
    t.tournament_id,
    l.location_id,

    m.home_score,
    m.away_score,

    m.home_score + m.away_score AS total_goals,

    ABS(m.home_score - m.away_score) AS goal_difference,

    CASE
        WHEN m.home_score > m.away_score THEN 'Home win'
        WHEN m.home_score < m.away_score THEN 'Away win'
        ELSE 'Draw'
    END AS match_result,

    m.neutral

FROM enriched m

LEFT JOIN {{ ref('dim_date') }} d
    ON m.match_date = d.full_date

LEFT JOIN {{ ref('dim_team') }} ht
    ON m.home_team = ht.team_name

LEFT JOIN {{ ref('dim_team') }} away
    ON m.away_team = away.team_name

LEFT JOIN {{ ref('dim_tournament') }} t
    ON m.tournament = t.tournament_name

LEFT JOIN {{ ref('dim_location') }} l
    ON m.city = l.city
   AND m.host_country = l.host_country