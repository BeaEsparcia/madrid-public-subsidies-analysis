-- PUBLIC SUBSIDIES ANALYSIS - COMMUNITY OF MADRID
-- SQL Queries used in this project


-- 1. Total number of records
SELECT COUNT(*) AS total_records
FROM subvenciones20260313;


-- 2. Date range covered by the dataset
SELECT 
    MIN(fecha_adjudicacion) AS start_date,
    MAX(fecha_adjudicacion) AS end_date
FROM subvenciones20260313;


-- 3. Total funding amount
SELECT SUM(importe) AS total_funding
FROM subvenciones20260313;


-- 4. Top 10 beneficiaries by total funding
SELECT adjudicatario_title,
       SUM(importe) AS total_received
FROM subvenciones20260313
GROUP BY adjudicatario_title
ORDER BY total_received DESC
LIMIT 10;


-- 5. Total amount received by top 10 beneficiaries
SELECT SUM(total_received) AS top10_funding
FROM (
    SELECT adjudicatario_title,
           SUM(importe) AS total_received
    FROM subvenciones20260313
    GROUP BY adjudicatario_title
    ORDER BY total_received DESC
    LIMIT 10
);


-- 6. Percentage of anonymized records
SELECT (
    (
        SELECT COUNT(*)
        FROM subvenciones20260313
        WHERE adjudicatario_title LIKE '%anonim%'
    ) * 1.0
    /
    (
        SELECT COUNT(*)
        FROM subvenciones20260313
    )
) * 100 AS anonymized_record_percentage;


-- 7. Funding assigned to anonymized vs identified beneficiaries
SELECT 
    CASE 
        WHEN adjudicatario_title LIKE '%anonim%' THEN 'ANONYMIZED'
        ELSE 'IDENTIFIED'
    END AS beneficiary_type,
    SUM(importe) AS total_amount
FROM subvenciones20260313
GROUP BY beneficiary_type;
