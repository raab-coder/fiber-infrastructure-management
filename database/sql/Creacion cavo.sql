--Crear la tabla dominio "tipo"
CREATE TABLE infraestructura.cavo_tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "tipo"
INSERT INTO infraestructura.cavo_tipo_dom (tipo, orden)
VALUES ('Minicavo', 1), ('Autoportante', 2);

--Crear la tabla dominio "sub_tipo"
CREATE TABLE infraestructura.cavo_sub_tipo_dom(
	id_sub_tipo SMALLSERIAL PRIMARY KEY,
	sub_tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "sub_tipo"
INSERT INTO infraestructura.cavo_sub_tipo_dom (sub_tipo, orden)
VALUES ('Negro', 1), ('Gris', 2), ('Afumex', 3), ('Eke', 4);


--Crear la tabla dominio "potencia"
CREATE TABLE infraestructura.cavo_potencia_dom(
	id_potencia SMALLSERIAL PRIMARY KEY,
	potencia TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "potencia"
INSERT INTO infraestructura.cavo_potencia_dom (potencia, orden)
VALUES ('24 Fo', 1), ('48 Fo', 2), ('72 Fo', 3), ('96 Fo', 4),
		('144 Fo', 5), ('192 Fo', 6), ('288 Fo', 7);


--Crear la tabla dominio "tendido"
CREATE TABLE infraestructura.cavo_tendido_dom(
	id_tendido SMALLSERIAL PRIMARY KEY,
	tendido TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "potencia"
INSERT INTO infraestructura.cavo_tendido_dom (tendido, orden)
VALUES ('Palifica', 1), ('Sototerra', 2), ('Faciata', 3), 
('Sototerra/Existente', 4);


-- Modificar tabla Origen cavo
ALTER TABLE infraestructura.cavo
ADD COLUMN codigo TEXT,
ADD COLUMN tipo SMALLINT,
ADD COLUMN sub_tipo SMALLINT,
ADD COLUMN potencia SMALLINT,
ADD COLUMN tendido SMALLINT,
ADD COLUMN longitud FLOAT,
ADD COLUMN hecho BOOLEAN DEFAULT FALSE,
ADD COLUMN nota TEXT;


--Creear relaciones de campo con tablas dominnio
ALTER TABLE infraestructura.cavo
ADD CONSTRAINT fk_cavo_tipo
FOREIGN KEY (tipo)
REFERENCES infraestructura.cavo_tipo_dom(id_tipo);

ALTER TABLE infraestructura.cavo
ADD CONSTRAINT fk_cavo_sub_tipo
FOREIGN KEY (sub_tipo)
REFERENCES infraestructura.cavo_sub_tipo_dom(id_sub_tipo);

ALTER TABLE infraestructura.cavo
ADD CONSTRAINT fk_cavo_potencia
FOREIGN KEY (potencia)
REFERENCES infraestructura.cavo_potencia_dom(id_potencia);

ALTER TABLE infraestructura.cavo
ADD CONSTRAINT fk_cavo_tendido
FOREIGN KEY (tendido)
REFERENCES infraestructura.cavo_tendido_dom(id_tendido);
