SELECT 
    "Utbildningsområde",
    COUNT(*) AS antal_sokningar
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY antal_sokningar DESC;

-- b) Number of APPROVED applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_beviljad
FROM applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY antal_beviljad DESC;

-- c) Number of REJECTED applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_avslag
FROM applications
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY antal_avslag DESC;

-- d) Number of APPROVED applications per education name in Data/IT
SELECT
    trim("Utbildningsnamn") AS utbildning_namn,
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
  AND "Utbildningsområde" = 'Data/IT'
GROUP BY trim("Utbildningsnamn")
ORDER BY antal DESC;

-- e) Number of REJECTED applications per education name in Data/IT
SELECT
    trim("Utbildningsnamn") AS utbildning_namn,
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Avslag'
  AND "Utbildningsområde" = 'Data/IT'
GROUP BY trim("Utbildningsnamn")
ORDER BY antal DESC;

-- f) Number of APPROVED applications per education provider and education name in Data/IT
SELECT
    trim("Utbildningsanordnare administrativ enhet") AS anordnare,
    trim("Utbildningsnamn") AS utbildning,
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
  AND "Utbildningsområde" = 'Data/IT'
GROUP BY anordnare, utbildning
ORDER BY anordnare, utbildning;

-- g) Top 5 counties by number of approved applications
-- "Flera kommuner" is not a county, so it is removed
SELECT
    "Län",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
  AND "Län" != 'Flera kommuner'
GROUP BY "Län"
ORDER BY antal DESC
LIMIT 5;

-- h) Share of distance and campus-based educations per education area
SELECT
    "Utbildningsområde",
    ROUND(100.0 * SUM(CASE WHEN "Studieform" = 'Distans' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_distans,
    ROUND(100.0 * SUM(CASE WHEN "Studieform" = 'Bunden'  THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_bunden
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY andel_distans DESC;

-- i) Number of educations that contain the word "AI"
-- LIKE is case-sensitive, so words like "Sustainable" are not counted
SELECT
    COUNT(DISTINCT trim("Utbildningsnamn")) AS antal
FROM applications
WHERE "Utbildningsnamn" LIKE '%AI%';