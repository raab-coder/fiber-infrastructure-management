--Crear la tabla dominio "tipo"
CREATE TABLE infraestructura.giunto_tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "tipo"
INSERT INTO infraestructura.giunto_tipo_dom (tipo, orden)
VALUES ('Muffola Di Linea', 1), ('Muffola Secondaria', 2), 
('Muffola Aerea Compatta', 3);

--Crear la tabla dominio "sub_tipo"
CREATE TABLE infraestructura.giunto_sub_tipo_dom(
	id_sub_tipo SMALLSERIAL PRIMARY KEY,
	sub_tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "sub_tipo"
INSERT INTO infraestructura.giunto_sub_tipo_dom (sub_tipo, orden)
VALUES ('Sototerra', 1), ('Aerea', 2), 
('Muro', 3);

--Crear la tabla dominio "Potencia"
CREATE TABLE infraestructura.giunto_potencia_dom(
	id_potencia SMALLSERIAL PRIMARY KEY,
	potencia TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "Potencia"
INSERT INTO infraestructura.giunto_potencia_dom (potencia, orden)
VALUES ('48 Fo', 1), ('72 Fo', 2), 
('144 Fo', 3), ('192 Fo', 4), ('288 Fo', 4);

--Crear la tabla dominio "Uso"
CREATE TABLE infraestructura.giunto_uso_dom(
	id_uso SMALLSERIAL PRIMARY KEY,
	uso TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "Uso"
INSERT INTO infraestructura.giunto_uso_dom (uso, orden)
VALUES ('Terminal', 1), ('Espilato', 2);




-- Modificar tabla Origen Giunto
ALTER TABLE infraestructura.giunto
ADD COLUMN codigo TEXT,
ADD COLUMN tipo SMALLINT,
ADD COLUMN sub_tipo SMALLINT,
ADD COLUMN potencia SMALLINT,
ADD COLUMN uso SMALLINT,
ADD COLUMN n_quartinas SMALLINT,
ADD COLUMN hecho BOOLEAN DEFAULT FALSE,
ADD COLUMN nota TEXT;


--Creear relaciones de campo con tablas dominnio
ALTER TABLE infraestructura.giunto
ADD CONSTRAINT fk_giunto_tipo
FOREIGN KEY (tipo)
REFERENCES infraestructura.giunto_tipo_dom(id_tipo);

ALTER TABLE infraestructura.giunto
ADD CONSTRAINT fk_giunto_sub_tipo
FOREIGN KEY (sub_tipo)
REFERENCES infraestructura.giunto_sub_tipo_dom(id_sub_tipo);

ALTER TABLE infraestructura.giunto
ADD CONSTRAINT fk_giunto_potencia
FOREIGN KEY (potencia)
REFERENCES infraestructura.giunto_potencia_dom(id_potencia);

ALTER TABLE infraestructura.giunto
ADD CONSTRAINT fk_giunto_uso
FOREIGN KEY (uso)
REFERENCES infraestructura.giunto_uso_dom(id_uso);
