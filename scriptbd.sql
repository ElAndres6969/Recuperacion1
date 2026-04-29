CREATE DATABASE IF NOT EXISTS cine;
USE cine;

CREATE TABLE IF NOT EXISTS pelicula (
    id_pelicula INT AUTO_INCREMENT PRIMARY KEY,
    director VARCHAR(128) NOT NULL, -- Requisito: VARCHAR(128) 
    titulo VARCHAR(128) NOT NULL,   -- Requisito: VARCHAR(128) 
    fecha DATETIME NOT NULL         -- Requisito: DATETIME 
);

CREATE TABLE IF NOT EXISTS admin (
    id_admin INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    clave VARCHAR(255) NOT NULL 
);

INSERT INTO admin (usuario, clave) VALUES ('admin', 'admin1234');

INSERT INTO pelicula (director, titulo, fecha) VALUES 
('Christopher Nolan', 'Inception', '2010-07-16 00:00:00'),
('Christopher Nolan', 'Interstellar', '2014-11-07 00:00:00'),
('Steven Spielberg', 'Jurassic Park', '1993-06-11 00:00:00'),
('Quentin Tarantino', 'Pulp Fiction', '1994-10-14 00:00:00');