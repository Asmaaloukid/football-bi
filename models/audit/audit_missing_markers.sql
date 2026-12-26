SELECT
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (
        WHERE scorer IS NULL
    ) AS scorer_null,

    COUNT(*) FILTER (
        WHERE UPPER(TRIM(CAST(scorer AS VARCHAR))) = 'NA'
    ) AS scorer_literal_na,

    COUNT(*) FILTER (
        WHERE minute IS NULL
    ) AS minute_null,

    COUNT(*) FILTER (
        WHERE UPPER(TRIM(CAST(minute AS VARCHAR))) = 'NA'
    ) AS minute_literal_na

FROM {{ source('raw', 'goalscorers') }}