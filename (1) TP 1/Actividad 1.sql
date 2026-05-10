
/*



*/

CREATE DATABASE Actividad_1
GO

USE Actividad_1

-- - El ID debe ser autonumérico comenzando desde 1 e incremente de a 1.
-- - El IDCarrera debe ser obligatorio y existir en la tabla de carreras.
-- - El Nombre debe ser obligatorio.
-- - La carga horaria debe ser obligatoria y ser un número entero positivo.

CREATE TABLE Carreras(
    ID VARCHAR (4) PRIMARY KEY NOT NULL,
    Nombre VARCHAR (100) NOT NULL, 
    Fecha_creacion DATE NOT NULL CHECK (Fecha_creacion <= getdate()),
    Mail VARCHAR (100) NOT NULL,
    Nivel VARCHAR (20) CHECK (Nivel IN ('Diplomatura', 'Pregrado', 'Grado', 'Posgrado'))
)

GO
CREATE TABLE Materias(
    ID SMALLINT PRIMARY KEY NOT NULL IDENTITY(1,1),
    IDCarrera VARCHAR (4) NOT NULL FOREIGN KEY REFERENCES Carreras (ID),
    Nombre VARCHAR (50) NOT NULL,
    Carga_Horaria SMALLINT NOT NULL CHECK (Carga_Horaria > 0)
)

GO
CREATE TABLE Alumnos(
    Legajo SMALLINT PRIMARY KEY NOT NULL IDENTITY (1000,1),
    IDCarrrra VARCHAR(4) NOT NULL FOREIGN KEY REFERENCES Carreras (ID), 
    Apellidos VARCHAR (100) NOT NULL,
    Nombres VARCHAR (100) NOT NULL,
    Fecha_de_nacimiento DATE NOT NULL CHECK (Fecha_de_nacimiento < getdate()),
    Mial VARCHAR (100) NOT NULL UNIQUE,
    Telefono VARCHAR (20)
)
