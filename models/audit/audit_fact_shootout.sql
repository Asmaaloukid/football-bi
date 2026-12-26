SELECT
    COUNT(*) AS total_shootouts,

    COUNT(DISTINCT shootout_id) AS unique_shootout_ids,

    COUNT(*) FILTER (
        WHERE match_id IS NULL
    ) AS missing_match_id,

    COUNT(*) FILTER (
        WHERE date_id IS NULL
    ) AS missing_date_id,

    COUNT(*) FILTER (
        WHERE winner_team_id IS NULL
    ) AS missing_winner_team_id,

    COUNT(*) FILTER (
        WHERE has_match = FALSE
    ) AS shootouts_without_match

FROM {{ ref('fact_shootout') }}