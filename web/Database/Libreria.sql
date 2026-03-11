CREATE DATABASE Libreria;
USE Libreria;

CREATE TABLE libros (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  descripcion TEXT NOT NULL,
  foto VARCHAR(255),
  precio DECIMAL(10,2) NOT NULL
);

INSERT INTO libros (nombre, descripcion, foto, precio)
VALUES ("El Principito", "El Principito, de Antoine de Saint-Exupéry, es un cuento poético y filosófico sobre un pequeño príncipe
 que viaja desde el asteroide B-612 por el universo. Tras un accidente en el desierto del Sahara, un aviador conoce al niño,
 quien narra sus encuentros con adultos peculiares, enseñando lecciones sobre la vida, la amistad, el amor (la rosa)
 y la pérdida de la inocencia", "https://cdn.bookey.app/20221121161223813/20221121161433575.png", 20000);

SELECT * FROM libros;