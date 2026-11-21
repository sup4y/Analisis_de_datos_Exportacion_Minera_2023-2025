/* =====================================================================
   Objetivo 02 - Evolución del peso exportado por país de destino
   Base de datos: ExportacionesCobre (modelo en 3FN)

   Pregunta 01: consulta con GROUP BY y SUM(CASE ...) por año
   Pregunta 02: función dbo.fn_ParticipacionPeso(@Anio)
   Pregunta 03: función dbo.fn_VariacionPeso(@AnioInicio, @AnioFin)
   ===================================================================== */

USE ExportacionesCobre;
GO

/* =====================================================================
   PREGUNTA 01
   ¿Cuál fue el peso neto exportado hacia cada país de destino en cada
   año del período 2023–2025?
   ===================================================================== */
SELECT pa.Pais          AS [País],
       t.Anio           AS [Año],
       SUM(d.PesoNetoKg) AS [Peso neto (kg)]
FROM dbo.DetalleExportacion AS d
JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
WHERE t.Anio BETWEEN 2023 AND 2025
GROUP BY pa.Pais, t.Anio
ORDER BY pa.Pais, t.Anio;

-- Total exportado por año
SELECT t.Anio            AS [Año],
       SUM(d.PesoNetoKg) AS [Peso neto total (kg)]
FROM dbo.DetalleExportacion AS d
JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
WHERE t.Anio BETWEEN 2023 AND 2025
GROUP BY t.Anio
ORDER BY t.Anio;

/* =====================================================================
   PREGUNTA 02
   ¿Qué porcentaje del peso total exportado concentró cada país en cada año?
   Se ingresa el año y devuelve cada país con su peso y su participación,
   de mayor a menor.
   ===================================================================== */

CREATE FUNCTION dbo.fn_ParticipacionPeso (@Anio SMALLINT)
RETURNS @Participacion TABLE (
    [Posición]          INT IDENTITY(1,1) PRIMARY KEY,
    [País]              NVARCHAR(50),
    [Peso neto (kg)]    DECIMAL(18,3),
    [Participación (%)] DECIMAL(5,2)
)
AS
BEGIN
    DECLARE @PesoTotal DECIMAL(18,3);

    -- Peso total exportado en el año
    SELECT @PesoTotal = SUM(d.PesoNetoKg)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
    WHERE t.Anio = @Anio;

    -- Peso y participación de cada país, de mayor a menor
    INSERT INTO @Participacion ([País], [Peso neto (kg)], [Participación (%)])
    SELECT pa.Pais,
           SUM(d.PesoNetoKg),
           ROUND(SUM(d.PesoNetoKg) * 100 / @PesoTotal, 2)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
    JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
    WHERE t.Anio = @Anio
    GROUP BY pa.Pais
    ORDER BY SUM(d.PesoNetoKg) DESC;

    RETURN;
END

SELECT * FROM dbo.fn_ParticipacionPeso(2023);
SELECT * FROM dbo.fn_ParticipacionPeso(2024);
SELECT * FROM dbo.fn_ParticipacionPeso(2025);

/* =====================================================================
   PREGUNTA 03
   ¿Cómo evolucionó el peso exportado hacia cada país entre 2023 y 2025
   y cuál tuvo mayor crecimiento?
   ===================================================================== */

CREATE FUNCTION dbo.fn_VariacionPeso (@AnioInicio SMALLINT, @AnioFin SMALLINT)
RETURNS @Variacion TABLE (
    [Posición]         INT IDENTITY(1,1) PRIMARY KEY,
    [País]             NVARCHAR(50),
    [Peso inicio (kg)] DECIMAL(18,3),
    [Peso fin (kg)]    DECIMAL(18,3),
    [Variación (kg)]   DECIMAL(18,3),
    [Variación (%)]    DECIMAL(7,1)
)
AS
BEGIN
    INSERT INTO @Variacion ([País], [Peso inicio (kg)], [Peso fin (kg)], [Variación (kg)], [Variación (%)])
    SELECT i.Pais,
           i.Peso,
           f.Peso,
           f.Peso - i.Peso,
           ROUND((f.Peso - i.Peso) * 100 / NULLIF(i.Peso, 0), 1)
    FROM (
        -- Peso de cada país en el año inicial
        SELECT pa.Pais, SUM(d.PesoNetoKg) AS Peso
        FROM dbo.DetalleExportacion AS d
        JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
        JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
        JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
        WHERE t.Anio = @AnioInicio
        GROUP BY pa.Pais
    ) AS i
    JOIN (
        -- Peso de cada país en el año final
        SELECT pa.Pais, SUM(d.PesoNetoKg) AS Peso
        FROM dbo.DetalleExportacion AS d
        JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
        JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
        JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
        WHERE t.Anio = @AnioFin
        GROUP BY pa.Pais
    ) AS f ON f.Pais = i.Pais
    ORDER BY (f.Peso - i.Peso) / NULLIF(i.Peso, 0) DESC;

    RETURN
END

SELECT * FROM dbo.fn_VariacionPeso(2023, 2024);
SELECT * FROM dbo.fn_VariacionPeso(2024, 2025);
SELECT * FROM dbo.fn_VariacionPeso(2023, 2025);
