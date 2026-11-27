CREATE OR REPLACE FUNCTION infraestructura.actualizar_cavo_campos()
RETURNS TRIGGER AS
$$
DECLARE
	V_inicio text;
	v_fin text;
BEGIN
	--Inicio: giuntos + pte del mismo armario
	SELECT string_agg(codigo,' - ')
	INTO v_inicio
	FROM(
		SELECT codigo FROM giuntos WHERE armario = NEW.armario
		UNION
		SELECT codigo FROM pte WHERE armario = NEW.armario
	)t;
	--Fin: giuntos + pte del mismo armario
	SELECT string_agg(codigo,' - ')
	INTO v_fin
	FROM(
		SELECT codigo FROM giuntos WHERE armario = NEW.armario
		UNION
		SELECT codigo FROM pte WHERE armario = NEW.armario
	)t;

	-- Asignacion
	NEW.inicio := v_inicio;
	NEW.fin := V_fin;

	--Tratta
	NEW.tratta := 'Tratta' || COALESCE(v_inicio,'') || ' - ' || COALESCE(v_fin,'');
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;



