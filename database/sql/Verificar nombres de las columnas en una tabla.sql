SELECT column_name
FROM information_schema.columns
WHERE table_schema = 'infraestructura'
  AND table_name = 'giunto';

--Otra forma
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_name ILIKE '%giunto%';