select
    date,
    home_team,
    away_team,
    home_score,
    away_score,
    tournament,
    city,
    country,
    neutral
from {{ source('raw', 'results') }}
where date = '1974-02-17'
  and home_team = 'Tahiti'
  and away_team = 'New Caledonia'