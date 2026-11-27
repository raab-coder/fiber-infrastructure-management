CREATE TABLE infraestructura.centrales (
    id_centrales SERIAL PRIMARY KEY,
    codigo TEXT NOT NULL UNIQUE,
    nombre TEXT NOT NULL
);

--Agregar campo
ALTER TABLE infraestructura.armarios
ADD COLUMN id_centrales INTEGER;

--Crear relacion
ALTER TABLE infraestructura.armarios
ADD CONSTRAINT fk_armarios_centrales
FOREIGN KEY (id_centrales)
REFERENCES infraestructura.centrales (id_centrales);


ALTER TABLE infraestructura.giunto
ADD COLUMN id_armarios INTEGER;

--Crear relacion
ALTER TABLE infraestructura.giunto
ADD CONSTRAINT fk_giuntos_armario
FOREIGN KEY (id_armarios)
REFERENCES infraestructura.centrales (id_centrales);