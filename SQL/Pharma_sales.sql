CREATE DATABASE pharma_sales;

USE pharma_sales;

CREATE TABLE stg_pharma_sales (
    datum date PRIMARY KEY,
    M01AB DECIMAL(12,2),
    M01AE DECIMAL(12,2),
    N02BA DECIMAL(12,2),
    N02BE DECIMAL(12,2),
    N05B DECIMAL(12,2),
    N05C DECIMAL(12,2),
    R03 DECIMAL(12,2),
    R06 DECIMAL(12,2)
);
alter table stg_pharma_sales
rename  to sales; -- Changing table name to short

SELECT * FROM SALES LIMIT 10; -- Check the imported records

SELECT COUNT(*) AS total_records,
SUM(sale_date is null) as missing_records
FROM sales; -- Check total records and missing values

SELECT COUNT(*) AS total_records
FROM sales
GROUP BY sale_date 
HAVING COUNT(*) >1; -- Check duplicate values

desc sales;

SET SQL_SAFE_UPDATES = 0;

UPDATE sales
SET sale_date = STR_TO_DATE(sale_date, '%d-%m-%Y');

alter table sales
modify column sale_date date;

select sale_date from sales
order by sale_date asc;

select datum
from stg_pharma_sales;

DROP table sales;
SELECT COUNT(*) AS total_records
FROM stg_pharma_sales
GROUP BY datum 
HAVING COUNT(*) >1; -- Check duplicate values


CREATE TABLE dim_date AS
SELECT
    datum,
    YEAR(datum) AS year,
    MONTH(datum) AS month,
    MONTHNAME(datum) AS month_name,
    QUARTER(datum) AS quarter
FROM stg_pharma_sales; -- Created dim_date table

CREATE TABLE dim_product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(20) NOT NULL UNIQUE
); -- Creating dim_product table

INSERT INTO dim_product (product_code)
VALUES
('M01AB'),
('M01AE'),
('N02BA'),
('N02BE'),
('N05B'),
('N05C'),
('R03'),
('R06');

ALTER TABLE dim_date
ADD PRIMARY KEY (datum);
CREATE TABLE fact_sales (
    datum DATE not null,
    product_id INT not null,
    sales_value DECIMAL(12,2),

    PRIMARY KEY (datum, product_id),

    FOREIGN KEY (datum)
        REFERENCES dim_date(datum),

    FOREIGN KEY (product_id)
        REFERENCES dim_product(product_id));

INSERT INTO fact_sales
SELECT datum, 1, M01AB FROM stg_pharma_sales

UNION ALL

SELECT datum, 2, M01AE FROM stg_pharma_sales

UNION ALL

SELECT datum, 3, N02BA FROM stg_pharma_sales

UNION ALL

SELECT datum, 4, N02BE FROM stg_pharma_sales

UNION ALL

SELECT datum, 5, N05B FROM stg_pharma_sales

UNION ALL

SELECT datum, 6, N05C FROM stg_pharma_sales

UNION ALL

SELECT datum, 7, R03 FROM stg_pharma_sales

UNION ALL

SELECT datum, 8, R06 FROM stg_pharma_sales;

SELECT * FROM dim_date LIMIT 10;

SELECT * FROM dim_product;

SELECT * FROM fact_sales LIMIT 20;