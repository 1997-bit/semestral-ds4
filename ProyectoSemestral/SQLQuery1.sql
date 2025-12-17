
CREATE DATABASE Basenotas

USE Basenotas

--  DROP TABLE IF EXISTS Notas

CREATE TABLE Notas (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Titulo NVARCHAR(200) NOT NULL,
    Contenido NVARCHAR(MAX),
    FechaCreacion DATETIME DEFAULT GETDATE(),
    UltimaModificacion DATETIME DEFAULT GETDATE()
)

INSERT INTO Notas (Titulo, Contenido) 
VALUES 
    ('Lista de compras', 'Aceite, arroz, lentejas, frutas'),
    ('Receta paella', 'Ingredientes: arroz, verduras, especias'),
    ('Comparativa electrodomésticos', 'Revisar marcas y precios'),
    ('Artículo para leer', 'Enlace sobre tecnología'),
    ('Presupuesto hogar', 'Estimación de gastos mensuales'),
    ('Tutorial pendiente', 'Ver video sobre programación'),
    ('Consejos organización', 'Tips para mantener orden'),
    ('Ofertas supermercado', 'Descuentos de esta semana'),
    ('Curso online', 'Cursos disponibles en internet'),
    ('Mantenimiento casa', 'Tareas de limpieza y reparación')

SELECT * FROM Notas

USE Basenotas
GO

CREATE PROCEDURE sp_ObtenerNotas
AS
BEGIN
    SELECT * FROM Notas ORDER BY UltimaModificacion DESC
END
GO

CREATE PROCEDURE sp_ObtenerNotaPorId
    @Id INT
AS
BEGIN
    SELECT * FROM Notas WHERE Id = @Id
END
GO

CREATE PROCEDURE sp_CrearNota
    @Titulo NVARCHAR(100),
    @Contenido NVARCHAR(MAX)
AS
BEGIN
    INSERT INTO Notas (Titulo, Contenido) 
    VALUES (@Titulo, @Contenido)
    
    SELECT SCOPE_IDENTITY() AS Id
END
GO

CREATE PROCEDURE sp_ActualizarNota
    @Id INT,
    @Titulo NVARCHAR(100),
    @Contenido NVARCHAR(MAX)
AS
BEGIN
    UPDATE Notas 
    SET 
        Titulo = @Titulo,
        Contenido = @Contenido,
        UltimaModificacion = GETDATE()
    WHERE Id = @Id
    
    SELECT @@ROWCOUNT AS FilasAfectadas
END
GO

CREATE PROCEDURE sp_EliminarNota
    @Id INT
AS
BEGIN
    DELETE FROM Notas WHERE Id = @Id
    SELECT @@ROWCOUNT AS FilasAfectadas
END
GO