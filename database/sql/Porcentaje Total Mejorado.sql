CREATE OR REPLACE VIEW infraestructura.avance AS

WITH
-- Giuntos agregados por armarios
giunto_agg AS(
	SELECT
		g.id_armarios,
		COUNT(DISTINCT g.id_giunto) AS total_giunto,
		COUNT(DISTINCT g.id_giunto) FILTER (WHERE g.hecho = true) AS giunto_hechos
	FROM infraestructura.giunto g 	
	GROUP BY g.id_armarios
),

--Pte agregados por armarios (a traves de giunto)
pte_agg AS(
	SELECT
		g.id_armarios,
		COUNT(DISTINCT p.id_pte) AS total_pte,
		COUNT(DISTINCT p.id_pte) FILTER (WHERE p.hecho = true) AS pte_hechos
	FROM infraestructura.giunto g 
	LEFT JOIN infraestructura.pte p
		ON p.id_giunto = g.id_giunto
	GROUP BY g.id_armarios
)

SELECT
	a.id_armarios AS armario,
	--Giunto
	COALESCE(g.total_giunto, 0) AS total_giunto,
	COALESCE(g.giunto_hechos, 0) AS giunto_hechos,

	ROUND(
		COALESCE(g.giunto_hechos, 0)::numeric /
		NULLIF(g.total_giunto, 0) * 100,
		2
	) AS avance_giunto,
	--Pte
	COALESCE(p.total_pte, 0) AS total_pte,
	COALESCE(p.pte_hechos, 0) AS pte_hechos,

	ROUND(
		COALESCE(p.pte_hechos, 0)::numeric /
		NULLIF(p.total_pte, 0) * 100,
		2
	) AS avance_pte,
	--Total General (sin duplicar)
	ROUND(
		(
			COALESCE(g.giunto_hechos, 0) +
			COALESCE(p.pte_hechos, 0)
		)::numeric
		/
		NULLIF(
			COALESCE(g.total_giunto, 0) +
			COALESCE(p.total_pte, 0),
			0
		) * 100,
		2
		
	) AS avance_total

FROM infraestructura.armarios a

LEFT JOIN giunto_agg g
	ON a.id_armarios = g.id_armarios

LEFT JOIN pte_agg p
	ON a.id_armarios = p.id_armarios;