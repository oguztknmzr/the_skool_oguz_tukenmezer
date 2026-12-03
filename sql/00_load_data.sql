-- Load "Tabell 3" from the MYH Excel file into a DuckDB table

INSTALL excel;
LOAD excel; 

CREATE OR REPLACE TABLE applications AS
SELECT *
FROM read_xlsx(
    'data/resultat-ansokningsomgang-2025.xlsx',
    sheet = 'Tabell 3' ,
    "range" = 'A7:AB1191' ,
    header = true
);