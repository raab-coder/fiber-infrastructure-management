CREATE OR REPLACE FUNCTION infraestructura.fn_nombre_trata()
RETURNS trigger AS
$$
DECLARE
    giunto_nombre text;
    pte_nombre text;
BEGIN

    -- Obtener nombre del giunto
    SELECT codigo INTO giunto_nombre
    FROM infraestructura.giunto
    WHERE 'g_' || id_giunto = NEW.inicio;

    -- Obtener nombre del pte
    SELECT codigo INTO pte_nombre
    FROM infraestructura.pte
    WHERE 'p_' || id_pte = NEW.fin;

    -- Generar nombre de la trata
    NEW.tratta := giunto_nombre || ' → ' || pte_nombre;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
