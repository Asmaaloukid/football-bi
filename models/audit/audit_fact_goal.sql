SELECT
    COUNT(*) AS total_goals,

    COUNT(DISTINCT goal_id) AS unique_goal_ids,

    COUNT(*) FILTER (
        WHERE match_id IS NULL
    ) AS missing_match_id,

    COUNT(*) FILTER (
        WHERE date_id IS NULL
    ) AS missing_date_id,

    COUNT(*) FILTER (
        WHERE goal_team_id IS NULL
    ) AS missing_goal_team_id

FROM {{ ref('fact_goal') }}