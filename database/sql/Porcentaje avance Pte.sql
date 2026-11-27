SELECT 
    a.id_armarios AS armario,
    COUNT(p.id_pte) AS total_pte,
    COUNT(*) FILTER (WHERE p.hecho = true) AS pte_hechos,
    ROUND(
        COUNT(*) FILTER (WHERE p.hecho = true)::numeric
        / NULLIF(COUNT(p.id_pte), 0) * 100,
        2
    ) AS avance_pte
FROM infraestructura.pte p
JOIN infraestructura.giunto g
    ON p.id_giunto = g.id_giunto
JOIN infraestructura.armarios a
    ON g.id_armarios = a.id_armarios
GROUP BY a.id_armarios;
