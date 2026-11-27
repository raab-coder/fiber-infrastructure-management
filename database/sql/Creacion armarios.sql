--Crear la tabla dominio "tipo"
CREATE TABLE infraestructura.armarios_tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "tipo"
INSERT INTO infraestructura.armarios_tipo_dom (tipo, orden)
VALUES ('Ottico Esterno', 1), ('Ottico Interno', 2);


--Modificar tabla Armarios
ALTER TABLE infraestructura.armarios
ADD COLUMN codigo SMALLINT,
ADD COLUMN central TEXT,
ADD COLUMN tipo SMALLINT,
ADD COLUMN n_utente SMALLINT,
ADD COLUMN hecho BOOLEAN DEFAULT false,
ADD COLUMN nota TEXT;


--Creear relaciones de campo con tablas dominnio
ALTER TABLE infraestructura.armarios
ADD CONSTRAINT fk_armarios_tipo
FOREIGN KEY (tipo)
REFERENCES infraestructura.armarios_tipo_dom(id_tipo);