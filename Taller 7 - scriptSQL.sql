-- ============================================================
-- TALLER: Tablas Relacionales y Tabla de Rompimiento
-- Base de datos: biblioteca_db
-- ============================================================


-- ============================================================
-- PARTE 1 – CREAR BASE DE DATOS
-- ============================================================
-- Ejecutar este comando desde psql o pgAdmin antes de conectarte:
--CREATE DATABASE biblioteca_db;



-- ============================================================
-- PARTE 2 – CREAR TABLAS
-- ============================================================

-- Tabla: libros
CREATE TABLE libros (
    codigo   VARCHAR(5)  PRIMARY KEY,
    titulo   VARCHAR(50) NOT NULL,
    paginas  INT         NOT NULL
);

-- Tabla: autores
CREATE TABLE autores (
    id      INT         PRIMARY KEY,
    nombre  VARCHAR(50) NOT NULL,
    pais    VARCHAR(30) NOT NULL
);


-- ============================================================
-- PARTE 3 – TABLA DE ROMPIMIENTO
-- ============================================================

-- Tabla: libro_autor (relaciona libros con autores)
-- Contiene clave compuesta + dos Foreign Keys + NOT NULL en todos los campos
CREATE TABLE libro_autor (
    la_libro_codigo_fk  VARCHAR(5) NOT NULL,
    la_autor_id_fk      INT        NOT NULL,
    anio_publicacion    INT        NOT NULL,

    -- Clave primaria compuesta
    CONSTRAINT pk_libro_autor PRIMARY KEY (la_libro_codigo_fk, la_autor_id_fk),

    -- Foreign Key hacia libros
    CONSTRAINT fk_libro FOREIGN KEY (la_libro_codigo_fk)
        REFERENCES libros(codigo),

    -- Foreign Key hacia autores
    CONSTRAINT fk_autor FOREIGN KEY (la_autor_id_fk)
        REFERENCES autores(id)
);


-- ============================================================
-- PARTE 4 – INSERTAR DATOS
-- ============================================================

-- Insertar 4 libros
INSERT INTO libros (codigo, titulo, paginas) VALUES
    ('L001', 'Cien años de soledad',     432),
    ('L002', 'El Principito',            96),
    ('L003', 'Don Quijote de la Mancha', 863),
    ('L004', 'Inteligencia Artificial',  512);

-- Insertar 3 autores
INSERT INTO autores (id, nombre, pais) VALUES
    (1, 'Gabriel García Márquez', 'Colombia'),
    (2, 'Antoine de Saint-Exupéry', 'Francia'),
    (3, 'Miguel de Cervantes', 'España');

-- Insertar 5 relaciones en libro_autor
INSERT INTO libro_autor (la_libro_codigo_fk, la_autor_id_fk, anio_publicacion) VALUES
    ('L001', 1, 1967),   -- García Márquez escribió Cien años de soledad
    ('L002', 2, 1943),   -- Saint-Exupéry escribió El Principito
    ('L003', 3, 1605),   -- Cervantes escribió Don Quijote (primera parte)
    ('L004', 1, 2021),   -- García Márquez (coautor ficticio) en libro de IA
    ('L004', 3, 2021);   -- Cervantes (coautor ficticio) en libro de IA


-- ============================================================
-- PARTE 5 – CONSULTAS SQL
-- ============================================================

-- Consulta 1: título del libro, nombre del autor, país y año de publicación
SELECT
    l.titulo            AS "Título",
    a.nombre            AS "Autor",
    a.pais              AS "País",
    la.anio_publicacion AS "Año de Publicación"
FROM libro_autor la
INNER JOIN libros  l ON la.la_libro_codigo_fk = l.codigo
INNER JOIN autores a ON la.la_autor_id_fk     = a.id;


-- Consulta 2: Libros publicados después del año 2020
SELECT
    l.titulo            AS "Título",
    la.anio_publicacion AS "Año de Publicación"
FROM libro_autor la
INNER JOIN libros l ON la.la_libro_codigo_fk = l.codigo
WHERE la.anio_publicacion > 2020;


-- Consulta 3: Autores de un país específico (ejemplo: Colombia)
SELECT
    a.nombre AS "Autor",
    a.pais   AS "País"
FROM autores a
WHERE a.pais = 'Colombia';


-- Consulta 4: Libros ordenados por año de publicación descendente
SELECT
    l.titulo            AS "Título",
    la.anio_publicacion AS "Año de Publicación"
FROM libro_autor la
INNER JOIN libros l ON la.la_libro_codigo_fk = l.codigo
ORDER BY la.anio_publicacion DESC;


-- Consulta 5: Cantidad de libros por autor (COUNT + GROUP BY)
SELECT
    a.nombre          AS "Autor",
    COUNT(la.la_libro_codigo_fk) AS "Cantidad de Libros"
FROM libro_autor la
INNER JOIN autores a ON la.la_autor_id_fk = a.id
GROUP BY a.nombre
ORDER BY "Cantidad de Libros" DESC;


-- ============================================================
-- PARTE 6 – MODIFICACIÓN DE TABLA
-- ============================================================

-- Agregar columna precio a la tabla libros
ALTER TABLE libros
    ADD COLUMN precio DOUBLE PRECISION;

-- Actualizar el precio de mínimo 3 libros
UPDATE libros SET precio = 45000 WHERE codigo = 'L001';
UPDATE libros SET precio = 25000 WHERE codigo = 'L002';
UPDATE libros SET precio = 38000 WHERE codigo = 'L003';
UPDATE libros SET precio = 60000 WHERE codigo = 'L004';

-- SELECT mostrando título y precio
SELECT
    titulo  AS "Título",
    precio  AS "Precio"
FROM libros;