-- Règle métier : remplacer un ancien nom de sélection par le nom actuel (selon la période)
SELECT
    s.* REPLACE (
    COALESCE(f0.current_name, s.home_team) AS home_team,
    COALESCE(f1.current_name, s.away_team) AS away_team
    )
FROM {{ ref('stg_results') }} s
LEFT JOIN {{ ref('stg_former_names') }} f0
    ON s.home_team = f0.former_name
    AND s.match_date BETWEEN f0.start_date AND f0.end_date
LEFT JOIN {{ ref('stg_former_names') }} f1
    ON s.away_team = f1.former_name
    AND s.match_date BETWEEN f1.start_date AND f1.end_date
