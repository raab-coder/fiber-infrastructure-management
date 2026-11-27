--Borra la tabla
DROP TABLE IF EXISTS infraestructura.obs_tipo_dom CASCADE;

--Tabla Dominio Tipo
CREATE TABLE infraestructura.obs_tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLINT
);

--Ingreso de datos del dominio 'tipo'
INSERT INTO infraestructura.obs_tipo_dom(tipo, orden)
VALUES ('Infraestructura', 1), ('Optico', 2), ('Otros', 3);


--Crear la tabla de Observaciones
CREATE TABLE infraestructura.observaciones_armario (
	id_obs SERIAL PRIMARY KEY,
	id_armario INTEGER NOT NULL, --relacion de la tabla armario
	usuario VARCHAR (100),
	fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	tipo SMALLINT,
	observacion TEXT NOT NULL
);

-- Agregar clave foranea a la tabla observacion
ALTER TABLE infraestructura.observaciones_armario
ADD CONSTRAINT fk_obs_tipo
FOREIGN KEY (tipo) REFERENCES infraestructura.obs_tipo_dom(id_tipo) ON DELETE CASCADE;

--Borrar los datos de la columna
UPDATE infraestructura.armarios
SET nota = NULL;

--Modificar campo nota tabla armario
ALTER TABLE infraestructura.armarios
ALTER COLUMN nota TYPE SMALLINT USING nota::SMALLINT;

-- Agregar clave foranea a la tabla armario
ALTER TABLE infraestructura.armarios
ADD CONSTRAINT fk_obs_nota
FOREIGN KEY (nota) REFERENCES infraestructura.observaciones_armario(id_obs) ON DELETE CASCADE;


