--Tabla Materiales
CREATE TABLE almacen.materiales(
	id_materiales SMALLSERIAL PRIMARY KEY,
	codigo_pnrr TEXT,
	codigo_fibercop TEXT,
	codigo_openfiber TEXT,
	tipo INT,
	descripcion TEXT,
	unidad_medida TEXT,
	precio FLOAT
);

--Dominio Tipo
CREATE TABLE almacen.materiales_tipo_dom(
	id_tipo SMALLSERIAL PRIMARY KEY,
	tipo TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);

--Ingreso de datos "tipo"
INSERT INTO almacen.materiales_tipo_dom (tipo, orden)
VALUES ('Infraestrucctura', 1), ('Optico', 2), 
('Otro', 3);


