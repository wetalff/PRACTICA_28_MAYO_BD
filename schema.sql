/*Crear una base de datos llamada UniversidadDB la cual maneja dos modulos:
academico y seguridad

Modulo academico: Carrera y Estudiante.

Modelo Seguridad: Cargo y Usuario.
*/

USE master; 
GO
ALTER DATABASE UniversidadDB
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

DROP DATABASE UniversidadDB;
GO

USE master; 
GO
DROP DATABASE IF EXISTS UniversidadDB; 
GO

CREATE DATABASE UniversidadDB; 
GO
USE UniversidadDB; 
GO

--Schema: es un contenedor logico que irve para organizar objetos dentro de una base de datos

create schema Academico
go

create schema Seguridad
go


create table Academico.Carrera(
id int primary key identity(1,1),
nombre nvarchar(100) not null,
precio decimal(10,2),
created_at datetime default getdate(),
updated_at datetime null,
deleted_at datetime
);
GO

Alter table Academico.Carrera
add constraint ck_update_at_AC CHECK(updated_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO

Alter table Academico.Carrera
add constraint ck_deleted_at_AC CHECK(deleted_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO


Alter table Academico.Carrera
add constraint ck_precio CHECK(precio > 0); -- Condicion para que el rpecio sea mayor a 0
GO


EXEC sp_rename
    N'Academico.Carrera.id',  --Renombrar columna para mayor contexto
    N'idCarrera',                 
    N'COLUMN';                    
GO




create table Academico.Estudiante(
id int identity(1,1)primary key,
cif varchar(8) unique not null,
nombres nvarchar(60) not null,
apellidos nvarchar(60)not null,
fechaNac datetime null,
idCarrera int foreign key references Academico.Carrera(idCarrera),
email nvarchar(120) null,
telefono nvarchar(60) null,
);
GO
Alter table Academico.Estudiante
Add created_at datetime default getdate(); --Agregamos atributos de fecha de creacion para su revision
GO

Alter table Academico.Estudiante
Add updated_at datetime null; --Agregamos atributos de fecha de actualizacion para su revision
GO

Alter table Academico.Estudiante
Add deleted_at datetime;      --Agregamos atributos de fecha de eliminacion para su revision
GO

Alter table Academico.Estudiante
add constraint ck_update_at_AE CHECK(updated_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO 

Alter table Academico.Estudiante
add constraint ck_deleted_at_AE CHECK(deleted_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO

EXEC sp_rename
    N'Academico.Estudiante.id',  -- Renombramos columna para mayor contexto
    N'idEstudiante',                 
    N'COLUMN';                    
GO

Alter table Academico.Estudiante
add constraint uq_email unique(email); --agregamos restriccion para que el correo sea unico
go

Alter table Academico.Estudiante
add constraint ck_email CHECK(email like '%@uamv.edu.ni'); --agregamos validacion para que el correo tenga que terminar en uamv...
go





create table Seguridad.Cargo(
idCargo int identity(1,1) primary key,
nombre nvarchar(60),
created_at datetime default getdate(),
updated_at datetime null,
deleted_at datetime
);
GO

Alter table Seguridad.Cargo
add constraint ck_update_at_SC CHECK(updated_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO

Alter table Seguridad.Cargo
add constraint ck_deleted_at_SC CHECK(deleted_at > created_at); --Condicion para que la fecha sea mayor a la de creacion
GO

Alter table Seguridad.Cargo
alter column nombre Nvarchar(60) not null;
GO --agregamos un not null para que no quede vacio

create table Seguridad.Usuario(
idUsuario int identity(1,1) primary key,
cif varchar(16) unique not null,
nombres nvarchar(60) not null,
apellidos nvarchar(60) not null,
fechaNac datetime null,
pw varbinary(60) not null,
email nvarchar(120) null,
created_at datetime default getdate(),
updated_at datetime null,
deleted_at datetime
);

Alter table Seguridad.Usuario
add constraint ck_update_at CHECK(updated_at > created_at) --Condicion para que la fecha sea mayor a la de creacion

Alter table Seguridad.Usuario
add constraint ck_deleted_at CHECK(deleted_at > created_at) --Condicion para que la fecha sea mayor a la de creacion


Alter table Seguridad.Usuario
alter column pw varbinary(64) not null --actualizamos el numero maximo de caracteres

Alter table Seguridad.Usuario
add constraint ck_pw CHECK(Len(pw)>= 12 ) --validamos que la password sea minimo de 12 digitos

GO
Alter table Seguridad.Usuario
add constraint uq_email unique(email); --hacemos unicos el correo
go

Alter table Seguridad.Usuario
add constraint ck_email CHECK(email like '%@uamv.edu.ni');--Validamos que el correo termine siempre en uamv...
go

Alter table Seguridad.Usuario
add idCargo int not null 
go --Agregamos idCargo para juntar el cargo con el usuario

ALter table Seguridad.Usuario
add constraint fk_Usuario_cargo foreign key(idCargo) References Seguridad.Cargo(idCargo); --agregamos foreign key para unir con seguridad.cargo


Insert into Academico.Carrera (nombre, precio) values
('ING.EN SISTEMAS', 1500),
('ARQUITECTURA', 1500),
('MEDICINA' ,2000);
SELECT * FROM Academico.Carrera;

Insert into Academico.Estudiante (cif, nombres, apellidos, fechaNac,idCarrera,email,telefono) values
('24014453','Alfredo David', 'Montalvan Osejo','2007-09-20', 1, 'admo@uamv.edu.ni',88888888),
('24014437','Jorge David', 'Molina Osejo','2008-09-20', 1, 'jdmo@uamv.edu.ni',88888654)
Select * from Academico.Estudiante

Insert into Seguridad.Cargo (nombre) values
('ADMIN'),
('SECRETARIA')
Select * from Seguridad.Cargo

Insert into Seguridad.Usuario (cif, Nombres, Apellidos, fechaNac, pw, email, idCargo) values
(24016678, 'Nazario Adan', 'Escoto Ortega', '2002-07-23',hashbytes('SHA2_256', 'Temp2026*'), 'ores@uamv.edu.ni',1),
(24026678, 'Alejandra Andrea', 'DelaRoca Ortega', '2004-07-23',hashbytes('SHA2_256', 'Temp2026*'), 'aldl@uamv.edu.ni',1)

 Select * from Seguridad.Usuario