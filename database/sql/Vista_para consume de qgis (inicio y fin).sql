CREATE OR REPLACE VIEW infraestructura.v_elementos_armario AS
SELECT 	
	g.id_giunto,
	g.codigo, 
	g.id_armarios,
	'giunto' AS tipo 
FROM infraestructura.giunto g

UNION ALL

SELECT 	
	p.id_pte,
	p.codigo, 
	g.id_armarios,
	'pte' AS tipo 
FROM infraestructura.pte p

JOIN infraestructura.giunto g
	ON p.id_giunto = g.id_giunto;