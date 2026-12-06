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