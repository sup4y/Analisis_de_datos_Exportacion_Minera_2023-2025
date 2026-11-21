/* =====================================================================
   Objetivo 03 - Estacionalidad y variaciones mensuales
   Base de datos: ExportacionesCobre (modelo en 3FN)

   Pregunta 01: consulta por año y mes + función dbo.fn_ResumenPesoMensual(@Anio)
   Pregunta 02: funciones dbo.fn_ParticipacionPesoMensual y dbo.fn_IndiceEstacional
   ===================================================================== */

USE ExportacionesCobre;
GO

/* =====================================================================
   PREGUNTA 01
   ¿Cómo varió mensualmente el peso exportado hacia América del Norte
   en cada año del período 2023–2025?
   ===================================================================== */

-- Peso neto por año y mes
SELECT t.Anio                                           AS [Año],
       t.Mes                                            AS [Mes],
       DATENAME(MONTH, DATEFROMPARTS(t.Anio, t.Mes, 1)) AS [Nombre mes],
       SUM(d.PesoNetoKg)                                AS [Peso neto (kg)]
FROM dbo.DetalleExportacion AS d
JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
WHERE t.Anio BETWEEN 2023 AND 2025
GROUP BY t.Anio, t.Mes
ORDER BY t.Anio, t.Mes;
GO

CREATE FUNCTION dbo.fn_ResumenPesoMensual (@Anio SMALLINT)
RETURNS @Resumen TABLE (
    [Año]                     SMALLINT,
    [Promedio mensual (kg)]   DECIMAL(18,3),
    [Mes más alto]            NVARCHAR(20),
    [Peso más alto (kg)]      DECIMAL(18,3),
    [Mes más bajo]            NVARCHAR(20),
    [Peso más bajo (kg)]      DECIMAL(18,3),
    [Máximo ÷ mínimo (veces)] DECIMAL(6,2)
)
AS
BEGIN
    DECLARE @Meses TABLE (Mes INT, Peso DECIMAL(18,3));
    DECLARE @MesAlto INT, @PesoAlto DECIMAL(18,3),
            @MesBajo INT, @PesoBajo DECIMAL(18,3);

    -- Peso de cada mes del año
    INSERT INTO @Meses (Mes, Peso)
    SELECT t.Mes, SUM(d.PesoNetoKg)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
    WHERE t.Anio = @Anio
    GROUP BY t.Mes;

    -- Mes con mayor y con menor peso
    SELECT TOP (1) @MesAlto = Mes, @PesoAlto = Peso FROM @Meses ORDER BY Peso DESC;
    SELECT TOP (1) @MesBajo = Mes, @PesoBajo = Peso FROM @Meses ORDER BY Peso ASC;

    INSERT INTO @Resumen
    SELECT @Anio,
           AVG(Peso),
           DATENAME(MONTH, DATEFROMPARTS(@Anio, @MesAlto, 1)), @PesoAlto,
           DATENAME(MONTH, DATEFROMPARTS(@Anio, @MesBajo, 1)), @PesoBajo,
           ROUND(@PesoAlto / @PesoBajo, 2)
    FROM @Meses;

    RETURN;
END
GO

SELECT * FROM dbo.fn_ResumenPesoMensual(2023);
SELECT * FROM dbo.fn_ResumenPesoMensual(2024);
SELECT * FROM dbo.fn_ResumenPesoMensual(2025);
GO

/* =====================================================================
   PREGUNTA 02
   ¿Qué meses presentan picos y valles de exportación de forma recurrente?
   Índice estacional = participación promedio del mes × 12
   (100 = mes promedio; ≥ 110 pico, ≤ 90 valle)
   ===================================================================== */

-- Participación de cada mes en el peso de su año
CREATE FUNCTION dbo.fn_ParticipacionPesoMensual (@AnioInicio SMALLINT, @AnioFin SMALLINT)
RETURNS @Participacion TABLE (
    [Año]               SMALLINT,
    [Mes]               INT,
    [Peso neto (kg)]    DECIMAL(18,3),
    [Participación (%)] DECIMAL(6,3)
)
AS
BEGIN
    INSERT INTO @Participacion
    SELECT t.Anio,
           t.Mes,
           SUM(d.PesoNetoKg),
           ROUND(SUM(d.PesoNetoKg) * 100 / a.PesoAnual, 3)
    FROM dbo.DetalleExportacion AS d
    JOIN dbo.Embarque AS e ON e.IdEmbarque = d.IdEmbarque
    JOIN dbo.Tiempo   AS t ON t.IdTiempo   = e.IdTiempo
    JOIN (
        -- Peso total de cada año
        SELECT t2.Anio, SUM(d2.PesoNetoKg) AS PesoAnual
        FROM dbo.DetalleExportacion AS d2
        JOIN dbo.Embarque AS e2 ON e2.IdEmbarque = d2.IdEmbarque
        JOIN dbo.Tiempo   AS t2 ON t2.IdTiempo   = e2.IdTiempo
        GROUP BY t2.Anio
    ) AS a ON a.Anio = t.Anio
    WHERE t.Anio BETWEEN @AnioInicio AND @AnioFin
    GROUP BY t.Anio, t.Mes, a.PesoAnual;

    RETURN;
END
GO

-- Índice estacional de cada mes, de mayor a menor
CREATE FUNCTION dbo.fn_IndiceEstacional (@AnioInicio SMALLINT, @AnioFin SMALLINT)
RETURNS @Indice TABLE (
    [Posición]                   INT IDENTITY(1,1) PRIMARY KEY,
    [Mes]                        INT,
    [Nombre mes]                 NVARCHAR(20),
    [Participación promedio (%)] DECIMAL(6,2),
    [Índice estacional]          DECIMAL(6,1),
    [Clasificación]              NVARCHAR(10)
)
AS
BEGIN
    INSERT INTO @Indice ([Mes], [Nombre mes], [Participación promedio (%)], [Índice estacional], [Clasificación])
    SELECT p.Mes,
           DATENAME(MONTH, DATEFROMPARTS(2025, p.Mes, 1)),
           ROUND(AVG(p.[Participación (%)]), 2),
           ROUND(AVG(p.[Participación (%)]) * 12, 1),
           IIF(AVG(p.[Participación (%)]) * 12 >= 110, N'Pico',
               IIF(AVG(p.[Participación (%)]) * 12 <= 90, N'Valle', N'Normal'))
    FROM dbo.fn_ParticipacionPesoMensual(@AnioInicio, @AnioFin) AS p
    GROUP BY p.Mes
    ORDER BY AVG(p.[Participación (%)]) DESC;

    RETURN;
END
GO

SELECT * FROM dbo.fn_ParticipacionPesoMensual(2023, 2025) ORDER BY [Mes], [Año];
SELECT * FROM dbo.fn_IndiceEstacional(2023, 2025);

-- Índice promedio por trimestre
SELECT CONCAT('T', (Mes + 2) / 3)          AS [Trimestre],
       ROUND(AVG([Índice estacional]), 1) AS [Índice promedio]
FROM dbo.fn_IndiceEstacional(2023, 2025)
GROUP BY CONCAT('T', (Mes + 2) / 3)
ORDER BY [Índice promedio] DESC;
