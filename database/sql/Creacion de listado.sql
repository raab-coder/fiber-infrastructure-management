/* Los elementos string van  con comillas siples '' los elementos se deben colocar con comillas
dobles "";
En PostgreSQL:

'texto' → se usa para valores string

"texto" → se usa para identificadores (nombres de esquema, tabla, columna)

sin comillas → cuando todo está en minúsculas y no tiene espacios
*/
SELECT * FROM "Infrsestructura"."Pte";

-- Codigo para colocar por defecto un valor en un campo "DEFAULT"
CREATE TABLE ejemplo (
    id serial PRIMARY KEY,
    estado text DEFAULT 'pendiente'
);

-- Para agregarlo a una tabla existente el valor por defecto
ALTER TABLE ejemplo
ALTER COLUMN estado SET DEFAULT 'pendiente';

-- Para evitar escrituras de valor distinto (Valores restringidos) "CHECK"
CREATE TABLE ejemplo (
    id serial PRIMARY KEY,
    estado text CHECK (estado IN ('pendiente', 'aprobado', 'rechazado'))
);

-- Uso de lista cerrada de valores "ENUM"
CREATE TYPE estado_tipo AS ENUM ('pendiente', 'aprobado', 'rechazado');

CREATE TABLE ejemplo (
    id serial PRIMARY KEY,
    estado estado_tipo
);

-- Uso de tablas relacionadas 
    -- tabla dominio
    CREATE TABLE estados (
    id serial PRIMARY KEY,
    nombre text UNIQUE
    );

    INSERT INTO estados (nombre)
    VALUES ('pendiente'), ('aprobado'), ('rechazado');

    --Relacion clave foranea
    CREATE TABLE ejemplo (
        id serial PRIMARY KEY,
        estado_id integer REFERENCES estados(id)
    );


