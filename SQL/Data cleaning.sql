
SELECT count(*)
FROM stg_pharma_sales;-- 1 check total records


-- 2. Check NULL values
SELECT
    COUNT(*) - COUNT(datum) AS missing_dates,
    COUNT(*) - COUNT(M01AB) AS missing_M01AB,
    COUNT(*) - COUNT(M01AE) AS missing_M01AE,
    COUNT(*) - COUNT(N02BA) AS missing_N02BA,
    COUNT(*) - COUNT(N02BE) AS missing_N02BE,
    COUNT(*) - COUNT(N05B) AS missing_N05B,
    COUNT(*) - COUNT(N05C) AS missing_N05C,
    COUNT(*) - COUNT(R03) AS missing_R03,
    COUNT(*) - COUNT(R06) AS missing_R06
FROM stg_pharma_sales;

-- 3. Check duplicate dates
SELECT datum, COUNT(*) AS duplicate_count
FROM stg_pharma_sales
GROUP BY datum
HAVING COUNT(*) > 1;