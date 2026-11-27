CREATE TABLE infraestructura.observaciones (

    id SERIAL PRIMARY KEY,
    tipo_elemento VARCHAR(20) NOT NULL,
    elemento_id INTEGER NOT NULL,
    fecha_observacion TIMESTAMP DEFAULT NOW(),
    observador VARCHAR(100),
    categoria VARCHAR(50),
    prioridad VARCHAR(20),
    estado VARCHAR(30),
    observacion TEXT,
    foto TEXT,
    created_at TIMESTAMP DEFAULT NOW()

);