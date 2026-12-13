-- Uppgift 2 - Data-driven decisions

-- 2a) Which providers apply the most in Data/IT? (window function)
-- RANK() gives the same place to providers with the same number
SELECT
    "Utbildningsanordnare administrativ enhet",
    COUNT(*) AS antal,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS plats
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsanordnare administrativ enhet"
ORDER BY plats
LIMIT 5;

-- 2b) Which providers applied in Data/IT but got no approval? (set operation)
-- EXCEPT removes the providers with at least one approval from all providers
SELECT "Utbildningsanordnare administrativ enhet"
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'

EXCEPT

SELECT "Utbildningsanordnare administrativ enhet"
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
  AND "Beslut" = 'Beviljad';

-- 2c) Do security educations in Data/IT get approved more often? (regex function)
-- | means "or", and 'i' makes the search case-insensitive
SELECT
    COUNT(*) AS antal,
    SUM(CASE WHEN "Beslut" = 'Beviljad' THEN 1 ELSE 0 END) AS beviljade,
    ROUND(100.0 * SUM(CASE WHEN "Beslut" = 'Beviljad' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_beviljad
FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
  AND regexp_matches("Utbildningsnamn", 'säkerhet|security|cyber', 'i');