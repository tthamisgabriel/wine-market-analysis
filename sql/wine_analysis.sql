-- Projeto: Wine Market Analysis
-- Objetivo: analisar preços, países, tipos e segmentação de vinhos.

-- 1. Ver as primeiras 10 linhas da tabela
SELECT *
FROM wines
LIMIT 10;


-- 2. Contar quantos vinhos existem no dataset
SELECT
    COUNT(*) AS total_wines
FROM wines;


-- 3. Ver quais países aparecem no dataset
SELECT DISTINCT
    country
FROM wines
ORDER BY country;


-- 4. Quantidade de vinhos por país
SELECT
    country,
    COUNT(*) AS total_wines
FROM wines
GROUP BY country
ORDER BY total_wines DESC;


-- 5. Top 10 vinhos mais caros
SELECT
    title,
    country,
    type,
    price,
    price_numeric
FROM wines
ORDER BY price_numeric DESC
LIMIT 10;


-- 6. Preço médio por país
SELECT
    country,
    COUNT(*) AS total_wines,
    ROUND(AVG(price_numeric), 2) AS average_price
FROM wines
WHERE price_unit = 'per bottle'
GROUP BY country
HAVING COUNT(*) >= 10
ORDER BY average_price DESC;


-- 7. Preço médio por tipo de vinho
SELECT
    type,
    COUNT(*) AS total_wines,
    ROUND(AVG(price_numeric), 2) AS average_price
FROM wines
WHERE price_unit = 'per bottle'
GROUP BY type
HAVING COUNT(*) >= 10
ORDER BY average_price DESC;


-- 8. Segmentação dos vinhos por faixa de preço
SELECT
    title,
    country,
    type,
    price,
    price_numeric,
    CASE
        WHEN price_numeric >= 50 THEN 'Premium'
        WHEN price_numeric >= 20 THEN 'Intermediário'
        ELSE 'Econômico'
    END AS price_segment
FROM wines
WHERE price_unit = 'per bottle'
ORDER BY price_numeric DESC;


-- 9. Regiões com maior preço médio
SELECT
    region,
    country,
    COUNT(*) AS total_wines,
    ROUND(AVG(price_numeric), 2) AS average_price
FROM wines
WHERE price_unit = 'per bottle'
AND region IS NOT NULL
GROUP BY region, country
HAVING COUNT(*) >= 5
ORDER BY average_price DESC;


-- 10. Uvas mais frequentes
SELECT
    grape,
    COUNT(*) AS total_wines
FROM wines
WHERE grape IS NOT NULL
GROUP BY grape
ORDER BY total_wines DESC
LIMIT 15;


-- 11. Uvas com maior preço médio
SELECT
    grape,
    COUNT(*) AS total_wines,
    ROUND(AVG(price_numeric), 2) AS average_price
FROM wines
WHERE price_unit = 'per bottle'
AND grape IS NOT NULL
GROUP BY grape
HAVING COUNT(*) >= 5
ORDER BY average_price DESC
LIMIT 15;


-- 12. Estilos com maior preço médio
SELECT
    style,
    COUNT(*) AS total_wines,
    ROUND(AVG(price_numeric), 2) AS average_price
FROM wines
WHERE price_unit = 'per bottle'
AND style IS NOT NULL
GROUP BY style
HAVING COUNT(*) >= 5
ORDER BY average_price DESC
LIMIT 20;


-- 13. Países com maior concentração de vinhos premium
SELECT
    country,
    COUNT(*) AS premium_wines,
    ROUND(AVG(price_numeric), 2) AS average_premium_price
FROM wines
WHERE price_unit = 'per bottle'
AND price_numeric >= 50
AND country IS NOT NULL
GROUP BY country
HAVING COUNT(*) >= 3
ORDER BY premium_wines DESC, average_premium_price DESC;