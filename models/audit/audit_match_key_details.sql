
with duplicate_matches as (
    select
        date,
        home_team,
        away_team,
        count(*) as occurrence_count
    from {{ source('raw', 'results') }}
    group by date, home_team, away_team
    having count(*) > 1
),

orphan_shootouts as (
    select
        s.date,
        s.home_team,
        s.away_team
    from {{ source('raw', 'shootouts') }} s
    left join {{ source('raw', 'results') }} r
        on s.date = r.date
        and s.home_team = r.home_team
        and s.away_team = r.away_team
    where r.date is null
)

select
    'duplicate_match' as issue_type,
    date,
    home_team,
    away_team,
    occurrence_count
from duplicate_matches

union all

select
    'orphan_shootout' as issue_type,
    date,
    home_team,
    away_team,
    1 as occurrence_count
from orphan_shootouts
