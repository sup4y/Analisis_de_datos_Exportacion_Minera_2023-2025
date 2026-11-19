/* =====================================================================
   Objetivo 01 - Pregunta 03
   ¿Qué nivel de concentración presentan los principales puertos y cómo
   cambió entre 2023 y 2025?

   Técnica: FUNCIÓN DE TABLA dbo.fn_Top3Puertos(@Anio)
   Se ingresa el año y devuelve los 3 puertos con mayor valor FOB,
   de mayor a menor, con el porcentaje que concentra cada uno.
     - Los embarques sin puerto declarado (IdPuerto NULL) no entran en el
       ranking, pero sí en el total del año (mismo criterio del Excel).
   ===================================================================== */

USE ExportacionesCobre;
GO

/* ---------- 1. Creación de la función de top 3 Puertos ---------- */

CREATE FUNCTION dbo.fn_Top3Puertos (@Anio SMALLINT)
RETURNS @Top3 TABLE (
    [Posición]          INT IDENTITY(1,1) PRIMARY KEY,
    Puerto              NVARCHAR(100),
    [FOB (US$)]         DECIMAL(18,2),
    [Participación (%)] DECIMAL(5,2)
)
AS
BEGIN
    DECLARE @FobTotal DECIMAL(18,2);

    -- FOB total del año (incluye los embarques sin puerto declarado)
    SELECT @FobTotal = SUM(d.US_FOB)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
    WHERE t.Anio = @Anio;

    -- Los 3 puertos con mayor FOB, de mayor a menor
    INSERT INTO @Top3 (Puerto, [FOB (US$)], [Participación (%)])
    SELECT TOP (3)
           p.Puerto,
           SUM(d.US_FOB),
           ROUND(SUM(d.US_FOB) * 100 / @FobTotal, 2)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
    JOIN dbo.Puerto   AS p ON p.IdPuerto   = e.IdPuerto
    WHERE t.Anio = @Anio
    GROUP BY p.Puerto
    ORDER BY SUM(d.US_FOB) DESC;

    RETURN;
END;
GO

SELECT * FROM dbo.fn_Top3Puertos(2023);
SELECT * FROM dbo.fn_Top3Puertos(2024);
SELECT * FROM dbo.fn_Top3Puertos(2025);
