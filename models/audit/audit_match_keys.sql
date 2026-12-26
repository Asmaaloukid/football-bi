
with duplicate_matches as (
    select
        date,
        home_team,
        away_team,
        count(*) as nb
    from {{ source('raw', 'results') }}
    group by date, home_team, away_team
    having count(*) > 1
),

duplicate_shootouts as (
    select
        date,
        home_team,
        away_team,
        count(*) as nb
    from {{ source('raw', 'shootouts') }}
    group by date, home_team, away_team
    having count(*) > 1
),

orphan_goals as (
    select g.*
    from {{ source('raw', 'goalscorers') }} g
    left join {{ source('raw', 'results') }} r
        on g.date = r.date
        and g.home_team = r.home_team
        and g.away_team = r.away_team
    where r.date is null
),

orphan_shootouts as (
    select s.*
    from {{ source('raw', 'shootouts') }} s
    left join {{ source('raw', 'results') }} r
        on s.date = r.date
        and s.home_team = r.home_team
        and s.away_team = r.away_team
    where r.date is null
)

select
    'duplicate_matches' as test_name,
    count(*) as problem_count
from duplicate_matches

union all

select
    'duplicate_shootouts',
    count(*)
from duplicate_shootouts

union all

select
    'orphan_goals',
    count(*)
from orphan_goals

union all

select
    'orphan_shootouts',
    count(*)
from orphan_shootouts
