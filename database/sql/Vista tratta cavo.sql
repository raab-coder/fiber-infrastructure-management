CREATE OR REPLACE VIEW infraestructura.v_tratta_cavo AS

SELECT
    'g_' || g.id_giunto AS id,
    g.codigo AS nombre,
    'giunto' AS tipo
FROM infraestructura.giunto g

UNION ALL

SELECT
    'p_' || p.id_pte AS id,
    p.codigo AS nombre,
    'pte' AS tipo
FROM infraestructura.pte p;