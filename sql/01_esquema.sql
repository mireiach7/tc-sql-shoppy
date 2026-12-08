PRAGMA foreign_keys = ON;

-- Borrar en orden inverso a las dependencias, para poder ejecutarlo varias veces
DROP TABLE IF EXISTS suministros;
DROP TABLE IF EXISTS piezas;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS categorias;

CREATE TABLE categorias (
    id_categoria  INTEGER PRIMARY KEY,
    nombre        TEXT NOT NULL UNIQUE
);

CREATE TABLE proveedores (
    id_proveedor  INTEGER PRIMARY KEY,
    nombre        TEXT NOT NULL,
    direccion     TEXT NOT NULL,
    ciudad        TEXT NOT NULL,
    provincia     TEXT NOT NULL
);

CREATE TABLE piezas (
    id_pieza      INTEGER PRIMARY KEY,
    nombre        TEXT NOT NULL,
    color         TEXT,
    precio        NUMERIC NOT NULL CHECK (precio >= 0),
    id_categoria  INTEGER NOT NULL REFERENCES categorias (id_categoria)
);

CREATE TABLE suministros (
    id_proveedor  INTEGER NOT NULL REFERENCES proveedores (id_proveedor),
    id_pieza      INTEGER NOT NULL REFERENCES piezas (id_pieza),
    fecha         DATE NOT NULL,
    cantidad      INTEGER NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (id_proveedor, id_pieza, fecha)
);