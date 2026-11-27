/*Codigo completo del almacen */
-- Table de Materiales
CREATE TABLE almacen.materiales(
	id_materiales SMALLSERIAL PRIMARY KEY,
	codigo_pnrr TEXT,
	codigo_fibercop TEXT,
	codigo_openfiber TEXT,
	tipo_registro INT,
	descripcion TEXT,
	precio FLOAT
);
--Crear la tabla dominio "tipo_registro"
CREATE TABLE almacen.tipo_registro_dom(
	id_tipo_registro SMALLSERIAL PRIMARY KEY,
	tipo_registro TEXT NOT NULL UNIQUE,
	descripcion TEXT,
	activo BOOLEAN DEFAULT TRUE,
	orden SMALLSERIAL
);
--Ingreso de datos "tipo"
INSERT INTO almacen.tipo_registro_dom (tipo_registro, orden)
VALUES ('Muffo', 1), ('Muffola Secondaria', 2), 
('Muffola Aerea Compatta', 3);
-- Tabla de Entrada de Materiales
CREATE TABLE almacen.entrada(
	id_entrada SMALLSERIAL PRIMARY KEY,
	id_materiales INT,
	fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	cantidad NUMERIC NOT NULL,
	FOREIGN KEY (id_materiales) REFERENCES almacen.materiales
);
-- Tabla de Salida de Materiales
CREATE TABLE almacen.salida(
	id_salida SMALLSERIAL PRIMARY KEY,
	id_materiales INT,
	fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	cantidad NUMERIC NOT NULL,
	FOREIGN KEY (id_materiales) REFERENCES almacen.materiales
);
-- Vista Almacen (Stock)
CREATE VIEW almacen.v_stock AS
SELECT
	m.id_materiales,
	m.codigo_pnrr,
	m.codigo_fibercop,
	m.codigo_openfiber,
	m.tipo_registro,
	m.descripcion,
	m.precio,
	COALESCE(e.total_entrada, 0) AS total_entrada,
	COALESCE(s.total_salida, 0) AS total_salida,
	COALESCE(e.total_entrada, 0) - COALESCE(s.total_salida, 0) AS stock_actual
FROM almacen.materiales_dom AS m

LEFT JOIN (
	SELECT
		id_materiales,
		SUM(cantidad) AS total_entrada
	FROM almacen.entrada
	GROUP BY id_materiales
) AS e 
ON m.id_materiales = e.id_materiales

LEFT JOIN (
	SELECT
		id_materiales,
		SUM(cantidad) AS total_salida
	FROM almacen.salida
	GROUP BY id_materiales
) AS s 
ON m.id_materiales = s.id_materiales;
-- Llama a la vista
SELECT * FROM almacen.v_stock;

