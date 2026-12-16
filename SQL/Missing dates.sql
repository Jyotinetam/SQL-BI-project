SELECT
    DATEDIFF(MAX(datum), MIN(datum)) + 1
        AS expected_calendar_days,
    COUNT(DISTINCT datum)
        AS available_dates,
    (DATEDIFF(MAX(datum), MIN(datum)) + 1)
        - COUNT(DISTINCT datum)
        AS missing_dates
FROM stg_pharma_sales;

SET SESSION cte_max_recursion_depth = 5000;

WITH RECURSIVE date_range AS (
    SELECT MIN(datum) AS missing_date
    FROM stg_pharma_sales

    UNION ALL

    SELECT DATE_ADD(missing_date, INTERVAL 1 DAY)
    FROM date_range
    WHERE missing_date < (
        SELECT MAX(datum)
        FROM stg_pharma_sales
    )
)

SELECT
    DAYNAME(d.missing_date) AS weekday,
    COUNT(*) AS missing_count
FROM date_range d
LEFT JOIN stg_pharma_sales s
    ON d.missing_date = s.datum
WHERE s.datum IS NULL
GROUP BY DAYNAME(d.missing_date)
ORDER BY missing_count DESC;

WITH RECURSIVE date_range AS (
    SELECT MIN(datum) AS missing_date
    FROM stg_pharma_sales

    UNION ALL

    SELECT DATE_ADD(missing_date, INTERVAL 1 DAY)
    FROM date_range
    WHERE missing_date < (
        SELECT MAX(datum)
        FROM stg_pharma_sales
    )
)

SELECT
    YEAR(d.missing_date) AS year,
    COUNT(*) AS missing_dates
FROM date_range d
LEFT JOIN stg_pharma_sales s
    ON d.missing_date = s.datum
WHERE s.datum IS NULL
GROUP BY YEAR(d.missing_date)
ORDER BY year;


WITH RECURSIVE date_range AS (
    SELECT MIN(datum) AS missing_date
    FROM stg_pharma_sales

    UNION ALL

    SELECT DATE_ADD(missing_date, INTERVAL 1 DAY)
    FROM date_range
    WHERE missing_date < (
        SELECT MAX(datum)
        FROM stg_pharma_sales
    )
)

SELECT
    MIN(d.missing_date) AS first_missing_date,
    MAX(d.missing_date) AS last_missing_date,
    COUNT(*) AS total_missing_dates
FROM date_range d
LEFT JOIN stg_pharma_sales s
    ON d.missing_date = s.datum
WHERE s.datum IS NULL;

SELECT
    MIN(datum) AS earliest_date,
    MAX(datum) AS latest_date,
    COUNT(*) AS total_records
FROM stg_pharma_sales;

SELECT datum
FROM stg_pharma_sales
ORDER BY datum
LIMIT 10;