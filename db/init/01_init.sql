
CREATE DATABASE IF NOT EXISTS tienda_online;
USE tienda_online;

DROP TABLE IF EXISTS RESENAS;
DROP TABLE IF EXISTS LINEAS_PEDIDO;
DROP TABLE IF EXISTS PEDIDOS;
DROP TABLE IF EXISTS PRODUCTOS;
DROP TABLE IF EXISTS CATEGORIAS;
DROP TABLE IF EXISTS CLIENTES;

-- CLIENTES
CREATE TABLE CLIENTES (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- CATEGORIAS
CREATE TABLE CATEGORIAS (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

-- PRODUCTOS
CREATE TABLE PRODUCTOS (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,

    -- El precio y el stock no pueden ser negativos.
    CONSTRAINT chk_precio CHECK (precio >= 0),
    CONSTRAINT chk_stock CHECK (stock >= 0),

    -- Impide borrar categorías que tengan productos.
    CONSTRAINT fk_producto_categoria
    FOREIGN KEY (id_categoria)
    REFERENCES CATEGORIAS(id_categoria)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- PEDIDOS
CREATE TABLE PEDIDOS (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(30) NOT NULL,
    total DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_total CHECK (total >= 0),

    FOREIGN KEY (id_cliente)
    REFERENCES CLIENTES(id_cliente)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- LINEAS_PEDIDO
CREATE TABLE LINEAS_PEDIDO (
    id_linea INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_precio_linea CHECK (precio_unitario >= 0),

    FOREIGN KEY (id_pedido)
    REFERENCES PEDIDOS(id_pedido)
    ON DELETE CASCADE,

    FOREIGN KEY (id_producto)
    REFERENCES PRODUCTOS(id_producto)
    ON DELETE RESTRICT
);

-- RESENAS
CREATE TABLE RESENAS (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    puntuacion INT NOT NULL,
    comentario TEXT,
    fecha_publicacion DATETIME DEFAULT CURRENT_TIMESTAMP,

    -- La puntuación debe estar entre 1 y 5.
    CONSTRAINT chk_puntuacion
    CHECK (puntuacion BETWEEN 1 AND 5),

    -- Un cliente solo puede reseñar una vez cada producto.
    CONSTRAINT uq_cliente_producto
    UNIQUE (id_cliente, id_producto),

    -- Al borrar un cliente se eliminan sus reseñas.
    FOREIGN KEY (id_cliente)
    REFERENCES CLIENTES(id_cliente)
    ON DELETE CASCADE,

    -- Al borrar un producto se eliminan sus reseñas.
    FOREIGN KEY (id_producto)
    REFERENCES PRODUCTOS(id_producto)
    ON DELETE CASCADE
);

-- DATOS DE EJEMPLO

INSERT INTO CLIENTES (nombre, apellidos, email) VALUES
('Carlos', 'García López', 'carlos@gmail.com'),
('Laura', 'Martínez Pérez', 'laura@gmail.com'),
('Ana', 'Sánchez Ruiz', 'ana@gmail.com');

INSERT INTO CATEGORIAS (nombre, descripcion) VALUES
('Periféricos', 'Teclados y ratones'),
('Monitores', 'Pantallas'),
('Almacenamiento', 'Discos y memorias');

INSERT INTO PRODUCTOS
(id_categoria, nombre, precio, stock) VALUES
(1, 'Teclado RGB', 79.99, 25),
(1, 'Ratón inalámbrico', 29.99, 40),
(2, 'Monitor 27 pulgadas', 189.99, 15),
(3, 'SSD 1TB', 99.99, 30);

INSERT INTO PEDIDOS
(id_cliente, estado, total) VALUES
(1, 'Entregado', 109.98),
(2, 'Pendiente', 189.99);

INSERT INTO LINEAS_PEDIDO
(id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 79.99),
(1, 2, 1, 29.99),
(2, 3, 1, 189.99);

INSERT INTO RESENAS
(id_cliente, id_producto, puntuacion, comentario) VALUES
(1, 1, 5, 'Muy buen producto'),
(2, 3, 4, 'Buena calidad'),
(3, 4, 5, 'Muy rápido');