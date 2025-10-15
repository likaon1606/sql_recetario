CREATE DATABASE recetario;
USE recetario;

CREATE TABLE ingredientes (
  id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  unidad_medida VARCHAR(50)
);
select * from ingredientes;

CREATE TABLE recetas (
  id_receta INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  categoria VARCHAR(50)
);

select * from recetas;

CREATE TABLE ingredientes_recetas (
  id_ingrediente INT,
  id_receta INT,
  cantidad DECIMAL(10,2),
  FOREIGN KEY (id_ingrediente) REFERENCES ingredientes(id_ingrediente),
  FOREIGN KEY (id_receta) REFERENCES recetas(id_receta)
);

select * from ingredientes_recetas;

SELECT 
    r.id_receta,
    r.nombre AS receta,
    i.nombre AS ingrediente,
    ir.cantidad,
    i.unidad_medida
FROM ingredientes_recetas ir
JOIN ingredientes i ON ir.id_ingrediente = i.id_ingrediente
JOIN recetas r ON ir.id_receta = r.id_receta
ORDER BY r.id_receta, i.nombre;	


CREATE TABLE compras (
  id_compra INT AUTO_INCREMENT PRIMARY KEY,
  id_ingrediente INT,
  fecha_compra DATE,
  cantidad DECIMAL(10,2),
  FOREIGN KEY (id_ingrediente) REFERENCES ingredientes(id_ingrediente)
);

-- poblar la bd para probar frontend
INSERT INTO ingredientes (nombre, unidad_medida) VALUES
('Huevo', 'pza'),
('Harina', 'gr'),
('Leche', 'ml'),
('Azúcar', 'gr');

INSERT INTO recetas (nombre, descripcion, categoria) VALUES
('Hot Cakes', 'verter 2 huevos, media taza de harina, media taza de leche', 'Desayuno'),
('Panques', 'vertes 3 huevos con media taza de leche, medio kilo de harina de trigo, amasar hasta que no se pegue y dejar reposar 2 horas, hacer los bollos y meter a 180 grados al horno por 20 minutos', 'Postre');

INSERT INTO ingredientes_recetas (id_ingrediente, id_receta, cantidad) VALUES
(1, 1, 2), 
(2, 1, 200),
(3, 1, 100),
(1, 2, 1),
(2, 2, 150),
(4, 2, 50);
