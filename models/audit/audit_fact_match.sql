SELECT
    COUNT(*) AS total_matches,
    COUNT(DISTINCT match_id) AS unique_match_ids,

    COUNT(*) FILTER (
        WHERE date_id IS NULL
    ) AS missing_date_id,

    COUNT(*) FILTER (
        WHERE home_team_id IS NULL
    ) AS missing_home_team_id,

    COUNT(*) FILTER (
        WHERE away_team_id IS NULL
    ) AS missing_away_team_id,

    COUNT(*) FILTER (
        WHERE tournament_id IS NULL
    ) AS missing_tournament_id,

    COUNT(*) FILTER (
        WHERE location_id IS NULL
    ) AS missing_location_id

FROM {{ ref('fact_match') }}