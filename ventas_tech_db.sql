CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

CREATE TABLE Categorias (
ID_categoria INT IDENTITY(1,1) PRIMARY KEY,
Nombre_categoria VARCHAR(50) NOT NULL,
Descripcion VARCHAR(200)
)

CREATE TABLE Clientes (
ID_cliente INT IDENTITY(1,1) PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE,
Ciudad VARCHAR(50),	​
Fecha_registro DATE NOT NULL
)

CREATE TABLE Productos (
ID_producto INT IDENTITY(1,1) PRIMARY KEY,
Nombre_producto VARCHAR(100) NOT NULL,
ID_categoria INT NOT NULL,
Precio DECIMAL(10,2) NOT NULL,
Stock INT DEFAULT 0,
Activo BIT DEFAULT 1,

CONSTRAINT FK_Productos_Categorias FOREIGN KEY (ID_categoria) REFERENCES Categorias(ID_categoria)
)

CREATE TABLE Ventas (
ID_venta INT IDENTITY(1,1)	PRIMARY KEY,
ID_cliente INT NOT NULL,
ID_producto	INT NOT NULL,
Cantidad	INT	NOT NULL,
Precio_unitario	DECIMAL(10,2)	NOT NULL,
Fecha_venta	DATE	NOT NULL,

CONSTRAINT FK_Ventas_Clientes FOREIGN KEY (ID_cliente) REFERENCES Clientes(ID_cliente),
CONSTRAINT FK_Ventas_Productos FOREIGN KEY (ID_producto) REFERENCES Productos(ID_producto)
);

INSERT INTO Categorias (nombre_categoria, descripcion) VALUES
  ('Computación','Laptops, PCs y monitores'),
  ('Accesorios','Periféricos y complementos'),
  ('Audio','Auriculares y parlantes'),
  ('Almacenamiento','Discos y memorias');


INSERT INTO Clientes (nombre, email, ciudad, fecha_registro) VALUES
  ('María López', 'maria@mail.com', 'Buenos Aires', '2024-01-05'),
  ('Carlos Ruiz', 'carlos@mail.com', 'Córdoba', '2024-01-10'),
  ('Ana Gómez', 'ana@mail.com', 'Rosario', '2024-02-01'),
  ('Pedro Sanz', 'pedro@mail.com', 'Mendoza', '2024-02-15'),
  ('Laura Torres', 'laura@mail.com', 'Tucumán', '2024-03-01');


INSERT INTO Productos (nombre_producto, id_categoria, precio, stock, activo) VALUES
  ('Laptop Pro 15', 1, 1200.00, 15, 1),
  ('Mouse Inalámbrico', 2, 28.00, 80, 1),
  ('Monitor 4K 27', 1, 450.00, 12, 1),
  ('Auriculares BT Pro', 3, 120.00, 35, 1),
  ('SSD Externo 1TB', 4, 130.00, 18, 1),
  ('Teclado Mecánico', 2, 95.00, 40, 1);


INSERT INTO Ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  (1, 1, 2, 1200.00, '2024-03-05'),
  (2, 2, 5,   28.00, '2024-03-06'),
  (3, 3, 1,  450.00, '2024-03-07'),
  (1, 4, 2,  120.00, '2024-03-08'),
  (4, 5, 3,  130.00, '2024-03-10'),
  (2, 6, 4,   95.00, '2024-03-11'),
  (5, 1, 1, 1200.00, '2024-03-12'),
  (3, 2, 8,   28.00, '2024-03-13'),
  (4, 4, 1,  120.00, '2024-03-14'),
  (5, 3, 2,  450.00, '2024-03-15');


SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Ventas;

