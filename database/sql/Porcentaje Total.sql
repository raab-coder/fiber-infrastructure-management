CREATE OR REPLACE VIEW infraestructura.resumen_armario AS
SELECT
    a.id_armarios AS armario,

    -- PTE
    COUNT(DISTINCT p.id_pte) AS total_pte,
    COUNT(DISTINCT p.id_pte) FILTER (WHERE p.hecho = true) AS pte_hechos,
    ROUND(
        COUNT(DISTINCT p.id_pte) FILTER (WHERE p.hecho = true)::numeric
        / NULLIF(COUNT(DISTINCT p.id_pte), 0) * 100,
        2
    ) AS avance_pte,

    -- GIUNTO
    COUNT(DISTINCT g.id_giunto) AS total_giunto,
    COUNT(DISTINCT g.id_giunto) FILTER (WHERE g.hecho = true) AS giunto_hechos,
    ROUND(
        COUNT(DISTINCT g.id_giunto) FILTER (WHERE g.hecho = true)::numeric
        / NULLIF(COUNT(DISTINCT g.id_giunto), 0) * 100,
        2
    ) AS avance_giunto,

    -- TOTAL GENERAL
    ROUND(
        (
            (
                COUNT(DISTINCT CASE WHEN p.hecho = true THEN p.id_pte END)
                +
                COUNT(DISTINCT CASE WHEN g.hecho = true THEN g.id_giunto END)
            )::numeric
            /
            NULLIF(
                COUNT(DISTINCT p.id_pte) +
                COUNT(DISTINCT g.id_giunto),
                0
            )
        ) * 100,
        2
    ) AS avance_total

FROM infraestructura.armarios a

LEFT JOIN infraestructura.giunto g
    ON a.id_armarios = g.id_armarios

LEFT JOIN infraestructura.pte p
    ON g.id_giunto = p.id_giunto

GROUP BY a.id_armarios;