
SELECT
    date,
    home_team,
    away_team,
    team,
    scorer,
    minute,
    own_goal,
    penalty,
    COUNT(*) AS occurrences

FROM {{ source('raw', 'goalscorers') }}

GROUP BY ALL

HAVING COUNT(*) > 1

ORDER BY occurrences DESC, date

