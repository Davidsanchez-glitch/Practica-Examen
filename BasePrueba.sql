-- Crear base de datos
CREATE DATABASE tienda;
USE tienda;

-- Tabla de clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    fecha_registro DATE
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

-- Tabla de pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha_pedido DATE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- Tabla detalle de pedidos
CREATE TABLE detalle_pedidos (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- Insertar clientes
INSERT INTO clientes (nombre, email, telefono, fecha_registro) VALUES
('Juan Pérez','juan@email.com','5551234','2024-01-10'),
('Ana López','ana@email.com','5555678','2024-02-15'),
('Carlos Gómez','carlos@email.com','5559012','2024-03-20');

-- Insertar productos
INSERT INTO productos (nombre, precio, stock) VALUES
('Laptop', 800.00, 10),
('Mouse', 15.50, 50),
('Teclado', 30.00, 25),
('Monitor', 200.00, 12);

-- Insertar pedidos
INSERT INTO pedidos (id_cliente, fecha_pedido) VALUES
(1,'2024-05-01'),
(2,'2024-05-03');

-- Insertar detalles de pedidos
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1,1,1,800.00),
(1,2,2,15.50),
(2,3,1,30.00);

SELECT clientes.nombre, pedidos.fecha_pedido, productos.nombre, detalle_pedidos.cantidad
FROM detalle_pedidos
JOIN pedidos ON detalle_pedidos.id_pedido = pedidos.id_pedido
JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
JOIN productos ON detalle_pedidos.id_producto = productos.id_producto;