-- Test métier : le nombre de buts enregistrés pour une équipe dans un match
-- ne doit pas dépasser son score. Le test échoue si des lignes sont retournées.
SELECT
    m.match_id,
    g.goal_team_id,
    COUNT(*) AS buts_enregistres
FROM {{ ref('fact_goal') }} g
JOIN {{ ref('fact_match') }} m
    ON g.match_id = m.match_id
GROUP BY m.match_id, g.goal_team_id, m.home_team_id, m.home_score, m.away_score
HAVING COUNT(*) > CASE
    WHEN g.goal_team_id = m.home_team_id THEN m.home_score
    ELSE m.away_score
END
