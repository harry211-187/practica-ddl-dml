CREATE TABLE Editoriales (
    id_editorial INT IDENTITY(1,1) PRIMARY KEY,
    nombre_editorial VARCHAR(50) NOT NULL,
    pais_origen VARCHAR(50) NOT NULL,
);
GO

CREATE TABLE Libros (
   id_libro INT IDENTITY(1,1) PRIMARY KEY,
   titulo VARCHAR(100) NOT NULL,
   precio DECIMAL(10,2) NOT NULL,
   id_editorial INT NOT NULL

CONSTRAINT FK_Libro_Editorial FOREIGN KEY (id_editorial)
REFERENCES Editoriales(id_editorial)
);
GO

ALTER TABLE Libros
ADD anio_publicacion INT NULL,
GO

CREATE TABLE Tabla_Basura (
  id_basura INT PRIMARY KEY,
  texto VARCHAR(20)
);
GO


DROP TABLE Tabla_Basura;
GO

INTSER INTO Editoriales (nombre_editorial, pais_origen)
VALUES ('Penguin Random House', 'Estados Unidos'),
       ('Planeta', 'España');
GO

INSERT INTO Libro (titulos, precio, id_editorial, anio_publicacion)
VALUES ('Cien años de soledad'. 350.50, 1, 1967');
GO

UPDATE Libros
SET precio = 300.00
WHERE titulo = 'Cien años de soledad';
GO

DELETE FROM Libros
WHERE titulo = 'Don quijote de la Mancha';
GO