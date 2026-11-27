/*permite ordenar los datos en un campo de texto con alguna reglas*/
SELECT *, split_part(codigo, ':', 1)::integer AS codigo_num
FROM infraestructura.pte
ORDER BY codigo_num ASC;