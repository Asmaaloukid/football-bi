WITH all_teams AS (

    SELECT home_team AS team_name
    FROM {{ ref('int_results') }}

    UNION

    SELECT away_team AS team_name
    FROM {{ ref('int_results') }}

    UNION

    SELECT goal_team AS team_name
    FROM {{ ref('int_goalscorers') }}

    UNION

    SELECT winner AS team_name
    FROM {{ ref('int_shootouts') }}

    UNION

    SELECT first_shooter AS team_name
    FROM {{ ref('int_shootouts') }}
    UNION
SELECT first_shooter AS team_name
FROM {{ ref('int_shootouts') }}

),

cleaned AS (

    SELECT DISTINCT TRIM(team_name) AS team_name
    FROM all_teams
    WHERE team_name IS NOT NULL
      AND TRIM(team_name) <> ''

)

SELECT
    ROW_NUMBER() OVER (ORDER BY team_name) AS team_id,
    team_name
FROM cleaned