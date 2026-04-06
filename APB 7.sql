/*******************************************************************************
 PROYECTO: SISTEMA DE GESTIÓN DE VENTAS - COMERCIO YA
 *******************************************************************************/

-- ==========================================
-- ESTRUCTURA BÁSICA Y CLIENTES
-- ==========================================

-- Crear la tabla de Clientes
CREATE TABLE Clientes (
    id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    email TEXT UNIQUE,
    telefono TEXT,
    ciudad TEXT
);

-- Insertar registros de ejemplo
INSERT INTO Clientes (nombre, email, telefono, ciudad) VALUES 
('Juan Pérez', 'juan.perez@email.com', '+56912345678', 'Santiago'),
('María García', 'm.garcia@email.com', '+56987654321', 'Antofagasta'),
('Carlos Soto', 'csoto@email.com', '+56955566677', 'Viña del Mar'),
('Ana López', 'alopez@email.com', '+56944433322', 'Antofagasta'),
('Roberto Muñoz', 'rmunoz@email.com', '+56911122233', 'Concepción');

-- ==========================================
-- TABLAS RELACIONADAS (JOIN)
-- ==========================================

-- Crear tablas de Productos y Ventas con llaves foráneas
CREATE TABLE Productos (
    id_producto INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_producto TEXT NOT NULL,
    precio REAL NOT NULL
    -- La columna 'stock' se agregará en la Lección 6 mediante ALTER TABLE
);

CREATE TABLE Ventas (
    id_venta INTEGER PRIMARY KEY AUTOINCREMENT,
    id_cliente INTEGER,
    id_producto INTEGER,
    fecha TEXT,
    cantidad INTEGER,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- Poblar tablas relacionadas
INSERT INTO Productos (nombre_producto, precio) VALUES 
('Mouse Inalámbrico', 15000),
('Teclado Mecánico', 45000),
('Monitor 24"', 120000);

INSERT INTO Ventas (id_cliente, id_producto, fecha, cantidad) VALUES 
(1, 1, '2026-04-01', 2),
(2, 3, '2026-04-02', 1),
(1, 2, '2026-04-03', 1),
(3, 1, '2026-04-04', 1),
(1, 1, '2026-04-05', 1); -- Juan Pérez hace una tercera compra

-- ==========================================
-- CONSULTAS AGRUPADAS Y AGREGACIÓN
-- ==========================================

-- Calcular el total de ventas por cliente
SELECT 
    c.nombre AS Cliente,
    SUM(v.cantidad * p.precio) AS Total_Gastado
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto
GROUP BY c.nombre;

-- ==========================================
-- CONSULTAS ANIDADAS
-- ==========================================

-- Listar clientes que han hecho más de una compra
SELECT nombre 
FROM Clientes 
WHERE id_cliente IN (
    SELECT id_cliente FROM Ventas GROUP BY id_cliente HAVING COUNT(id_venta) > 1
);

-- Obtener el producto más vendido
SELECT nombre_producto 
FROM Productos 
WHERE id_producto = (
    SELECT id_producto FROM Ventas GROUP BY id_producto ORDER BY SUM(cantidad) DESC LIMIT 1
);

-- ==========================================
-- MANIPULACIÓN DDL Y DML
-- ==========================================

-- Modificar tabla para agregar columna stock
ALTER TABLE Productos ADD COLUMN stock INTEGER;

-- Actualizar stock inicial y posterior a ventas
UPDATE Productos SET stock = 50 WHERE id_producto = 1;
UPDATE Productos SET stock = 20 WHERE id_producto = 2;
UPDATE Productos SET stock = 10 WHERE id_producto = 3;
UPDATE Productos SET stock = stock - 4 WHERE id_producto = 1;
UPDATE Productos SET stock = stock - 1 WHERE id_producto = 2;
UPDATE Productos SET stock = stock - 1 WHERE id_producto = 3;

-- Eliminar un producto obsoleto
INSERT INTO Productos (nombre_producto, precio, stock) VALUES ('Producto Fallido', 100, 0);
DELETE FROM Productos WHERE nombre_producto = 'Producto Fallido';

-- CONSULTA FINAL DE VERIFICACIÓN
SELECT * FROM Productos;