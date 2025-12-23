Create schema TECNO_DB;

USE TECNO_DB;

CREATE TABLE IF NOT EXISTS `Facturas` (
	`id_factura` int AUTO_INCREMENT NOT NULL UNIQUE,
	`Letra` char(255) NOT NULL,
	`Numero` int NOT NULL,
	`id_diente` int NOT NULL,
	`Fecha` date NOT NULL,
	`Monto` double NOT NULL,
	PRIMARY KEY (`id_factura`)
);

CREATE TABLE IF NOT EXISTS `Clientes` (
	`id_cliente` int AUTO_INCREMENT NOT NULL UNIQUE,
	`Nombre` varchar(25) NOT NULL,
	`Apellido` varchar(25) NOT NULL,
	`Cuit` char(16) NOT NULL,
	`Domicilio` varchar(50) NOT NULL,
	`Comentario` varchar(50) NOT NULL,
	PRIMARY KEY (`id_cliente`)
);

CREATE TABLE IF NOT EXISTS `Articulos` (
	`id_articulos` int AUTO_INCREMENT NOT NULL UNIQUE,
	`Nombre` varchar(50) NOT NULL,
	`Precio` double NOT NULL,
	`Stock` int NOT NULL,
	PRIMARY KEY (`id_articulos`)
);

CREATE TABLE IF NOT EXISTS `Detalle` (
	`id_detalle` int AUTO_INCREMENT NOT NULL UNIQUE,
	`id_factura` int NOT NULL,
	`id_articulos` int NOT NULL,
	`Cantidad` int NOT NULL,
	PRIMARY KEY (`id_detalle`)
);

ALTER TABLE `Facturas` ADD CONSTRAINT `Facturas_fk3` FOREIGN KEY (`id_diente`) REFERENCES `Clientes`(`id_cliente`);


ALTER TABLE `Detalle` ADD CONSTRAINT `Detalle_fk1` FOREIGN KEY (`id_factura`) REFERENCES `Facturas`(`id_factura`);

ALTER TABLE `Detalle` ADD CONSTRAINT `Detalle_fk2` FOREIGN KEY (`id_articulos`) REFERENCES `Articulos`(`id_articulos`);


create table localidades
(localidadID INT auto_increment PRIMARY KEY,
Nombre varchar(40),
CP varchar(10),
Provincia varchar(20)
);	


/* Modificar la tabla FACTURAS tomando en
cuenta las siguientes consideraciones:

a. Asignar la restricción UNSIGNED al campo
Monto, manteniendo el tipo de dato ya
definido para el campo */

describe facturas;

-- a)
alter table facturas
modify column Monto double unsigned;


/*
Modificar la tabla ARTICULOS tomando
en cuenta las siguientes consideraciones:

c. Cambiar el tipo de dato del campo Nombre
para que admita hasta 75 caracteres.

d. Asignar las restricciones UNSIGNED y
NOT NULL al campo Precio, manteniendo
el tipo de dato ya definido para el campo.
*/

describe articulos;

-- c)
alter table articulos
modify column Nombre varchar(75) null; 

-- d)
alter table articulos
modify column Precio double unsigned not null;

/* e. Asignar las restricciones UNSIGNED y
NOT NULL al campo Stock, manteniendo
el tipo de dato ya definido para el campo*/

-- e)

alter table articulos
modify column Stock int unsigned not null;

/* f. Modificar la tabla CLIENTES. Tomar en
cuenta las siguientes consideraciones:

Cambiar el tipo de dato del campo Nombre
para que admita hasta 30 caracteres y
asigne la restricción correspondiente para
que su carga sea obligatoria.*/

describe clientes;

alter table CLIENTES
MODIFY column Nombre varchar(30) null;

/*g. Cambiar el tipo de dato del campo
Apellido para que admita hasta 35
caracteres y asigne la restricción
correspondiente para que su carga
sea obligatoria.*/

alter table clientes
modify column Apellido varchar(35) null;

/*h. Cambiar el nombre del campo
Comentarios por Observaciones y su
tipo de dato para que admita hasta
255 caracteres.*/

alter table Clientes
rename column Comentario to Observaciones;

alter table Clientes
modify column Observaciones varchar(255);


/*i. Crear un PROMPT para que la IA
modifique el código que venimos
desarrollando, de tal forma que se
relacionen las tablas CLIENTES y
LOCALIDADES. */

-- relacion entre tablas mediante la creacion de una columna y crear una FK

ALTER TABLE Clientes
ADD COLUMN localidadID INT;

ALTER TABLE Clientes
ADD CONSTRAINT fk_clientes_localidades
FOREIGN KEY (localidadID)
REFERENCES localidades(localidadID);


/* j.. Cargar 5 registros en la tabla LOCALIDADES, tal como se detallan a continuación:

Primera localidad,
lodalidadid:1
Nombre: CABA
CP:1000 
Provincia: Buenos Aires

Segunda localidad,
lodalidadid:2
Nombre: Rosario
CP:2000 
Provincia: Santa Fe

Tercera localidad,
lodalidadid:3
Nombre: Cordoba
CP:5000
Provincia: Cordoba

Cuarta localidad,
lodalidadid:4
Nombre: San Miguel de Tucuman
CP:4000
Provincia: Tucuman


Quinta localidad,
lodalidadid:5
Nombre: Neuquen
CP:8300
Provincia: Neuquen

*/

insert into localidades 
Values (1,'CABA',1000,'Buenos Aires'),(2,'Rosario',2000,'Santa Fe'),(3,'Cordoba',5000,'Cordoba'),(5,'Neuquen',8300,'Neuquen');

describe localidades;

select * from localidades;

use tecno_db;

insert into localidades values (4,'San Miguel de Tucuman',4000,'Tucuman');

/* Luego cargar estos registros en la tabla de clientes:

Primer cliente
ClienteID: 5
Nombre: Santiago
Apellido: González
CUIT: 23-24582359-9
Dirección: Uriburu 558 - 7ºA
Comentarios: VIP
Localidad: 3

Segundo cliente
ClienteID: 14
Nombre: Gloria
Apellido: Fernández
CUIT: 23-35965852-5
Dirección: Constitución 323
Comentarios: GBA
Localidad: 1

Tercer cliente
ClienteID: 17
Nombre: Gonzalo
Apellido: López
CUIT: 23-33587416-0
Dirección: Arias 2624
Comentarios: GBA
Localidad: 5

Cuarto cliente
ClienteID: 26
Nombre: Carlos
Apellido: García
CUIT: 23-42321230-9
Dirección: Pasteur 322 - 2ºC
Comentarios: VIP
Localidad: 2

Quinto cliente
ClienteID: 50
Nombre: Micaela
Apellido: Altieri
CUIT: 23-22885566-5
Dirección: Santamarina 1255
Comentarios: GBA
Localidad: 4
*/

insert into clientes values
(5, 'Santiago','Gonzalez',23-24582359-9,'Uriburu 558 - 7ºA','VIP',3),(14,'Gloria','Fernandez', 23-35965852-5,'Constitución 323','GBA',1),(17,'Gonzalo','Lopez',23-33587416-0,'Arias 2624','GBA',5),(26,'Carlos','Garcia',23-42321230-9,'Pasteur 322 - 2ºC','VIP',2),(50,'Micaela','Altieri',23-22885566-5,'Santamarina 1255','GBA',4);


SET SQL_SAFE_UPDATES = 0;

UPDATE clientes
SET Cuit = '23-24582359-9'
WHERE id_cliente = 5;

UPDATE clientes
SET Cuit = '23-35965852-5'
WHERE id_cliente = 14;

UPDATE clientes
SET Cuit = '23-33587416-0'
WHERE id_cliente = 17;

UPDATE clientes
SET Cuit = '23-42321230-9'
WHERE id_cliente = 26;

UPDATE clientes
SET Cuit = '23-22885566-5'
WHERE id_cliente = 50;

SET SQL_SAFE_UPDATES = 1;


/*Cargar 4 registros en la tabla ARTICULOS, tal como se detallan a continuación:*/

insert into articulos 
values ( 95,'Webcam con Micrófono Plug & Play',513.35,39),(157,' Apple AirPods Pro',979.75,152),(335,' Lavasecarropas Automático Samsung',1589.50,12),(411,' Gloria Trevi / Gloria / CD+DVD',2385.70,2);

/*Cargar 5 registros en la tabla FACTURAS, tal como se detallan a continuación:*/

insert into facturas
values (1,'A',28,14,'2021-03-18',1589.50),(2,'A',39,26,'2021-04-12',979.75),(3,'B',8,17,' 2021-04-25', 513.35),(4,'B',12,5,'2021-05-01',2385.70),(5,'B',19,50,'2022-05-26', 979.75);


SELECT id_factura, Fecha
FROM facturas
WHERE id_factura = 3;


/* generar 15 registros con IA*/

INSERT INTO detalle (id_factura, id_articulos, Cantidad) VALUES
(1, 95, 2),
(1, 157, 1),
(1, 335, 3),

(2, 95, 1),
(2, 157, 2),
(2, 411, 1),

(3, 95, 4),
(3, 335, 2),
(3, 411, 1),

(4, 157, 3),
(4, 335, 1),
(4, 411, 2),

(5, 95, 2),
(5, 157, 1),
(5, 335, 3);




