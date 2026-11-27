--Crear la tabla dominio "tipo"
CREATE TABLE infraestructura.tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "tipo"
INSERT INTO infraestructura.tipo_dom (tipo, orden)
VALUES ('Pte Columnina', 1), ('Pte Muro Externo', 2), 
('Pte Muro Interno', 3), ('Pte Interno Edificio', 4), 
('Pte Soterraneo', 5);

--Crear la tabla domino "uso"
CREATE TABLE infraestructura.uso_dom(
	id_uso SMALLSERIAL PRIMARY KEY,
	uso TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "uso"
INSERT INTO infraestructura.uso_dom (uso, orden)
VALUES ('Terminal', 1), ('Transito', 2);

--Crear la tabla domino "potencia"
CREATE TABLE infraestructura.potencia_dom(
	id_potencia SMALLSERIAL PRIMARY KEY,
	potencia TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "potencia"
INSERT INTO infraestructura.potencia_dom (potencia, orden)
VALUES ('16 Fo', 1), ('24 Fo', 2), ('48 Fo', 3);

-- Modificar tabla Origen Pte
ALTER TABLE infraestructura.pte
ADD COLUMN codigo TEXT,
ADD COLUMN tipo SMALLINT,
ADD COLUMN potencia SMALLINT,
ADD COLUMN uso SMALLINT,
ADD COLUMN n_quartinas SMALLINT DEFAULT 1,
ADD COLUMN hecho BOOLEAN DEFAULT FALSE;

--Creear relaciones de campo con tablas dominnio
ALTER TABLE infraestructura.pte
ADD CONSTRAINT fk_pte_tipo
FOREIGN KEY (tipo)
REFERENCES infraestructura.tipo_dom(id_tipo);

ALTER TABLE infraestructura.pte
ADD CONSTRAINT fk_pte_uso
FOREIGN KEY (uso)
REFERENCES infraestructura.uso_dom(id_uso);

ALTER TABLE infraestructura.pte
ADD CONSTRAINT fk_pte_potencia
FOREIGN KEY (potencia)
REFERENCES infraestructura.potencia_dom(id_potencia);


