
-- crear base de datos
 
create database Facturacion 
go
use Facturacion
go

-- crear tablas
-- Cliente = id, nombre, telefono, y direccion
-- Factura = idfactura, fecha, cajero, idcliente
-- DetalleFactura = idfactura, articulo, precioarticulo, cantidad, subtotal 

-- Tabla de clientes 

create table Cliente 
(
 id int primary key identity (100,100), -- 100 -200 -300-400
 nombre varchar(50) not null, -- campo obligatorio 
 telefono varchar(13) null, -- campo no obligatorio
 direccion varchar(100)
)

create table Factura
(
 id int identity (1,1), -- llave primaria 
 fecha datetime Default Getdate(),
 cajero varchar (50) not null, 
 idcliente int, 
 CONSTRAINT FK_IDCLIENTE FOREIGN KEY (idcliente) REFERENCES	Cliente(id),
 CONSTRAINT PK_ID PRIMARY KEY (id)
)

create table DetalleFactura 
(
 id int,
 articulo varchar(100),
 precio decimal(12,8) not null Default 1,
 cantidad int not null  default 1,
 subtotal decimal(12,8),
 CONSTRAINT FK_IDDETALLEFACTURA FOREIGN KEY (id) REFERENCES factura(id)
)