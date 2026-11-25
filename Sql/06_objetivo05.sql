/* =====================================================================
   Objetivo 05 - Estimación y comparación del peso exportado, enero–junio 2026
   Base de datos: ExportacionesCobre (modelo en 3FN)

   Pregunta 03: funciones dbo.fn_ComparacionMensual2026 y dbo.fn_ComparacionSemestre2026

   Estimado = regresión lineal múltiple con estacionalidad (Python, P02):
     Tendencia        = (peso 2025 − peso 2023) ÷ 288          (kg por mes)
     Estimado del mes = promedio del mes en 2023–2025 + 24 × tendencia
   ===================================================================== */

USE ExportacionesCobre;
GO

/* =====================================================================
   PREGUNTA 03
   ¿Qué tan cerca estuvo la estimación del peso realmente exportado
   hacia cada país en el primer semestre de 2026?
   ===================================================================== */

-- Estimado vs. real por país y mes (enero a junio 2026)
CREATE FUNCTION dbo.fn_ComparacionMensual2026 ()
RETURNS @Comparacion TABLE (
    [País]            NVARCHAR(50),
    [Mes]             INT,
    [Nombre mes]      NVARCHAR(20),
    [Estimado (kg)]   DECIMAL(18,3),
    [Real 2026 (kg)]  DECIMAL(18,3),
    [Diferencia (kg)] DECIMAL(18,3),
    [Diferencia (%)]  DECIMAL(7,1)
)
AS
BEGIN
    INSERT INTO @Comparacion
    SELECT h.Pais,
           h.Mes,
           DATENAME(MONTH, DATEFROMPARTS(2026, h.Mes, 1)),
           h.Promedio + 24 * v.[Variación (kg)] / 288,
           r.Peso,
           r.Peso - (h.Promedio + 24 * v.[Variación (kg)] / 288),
           ROUND((r.Peso - (h.Promedio + 24 * v.[Variación (kg)] / 288)) * 100
                 / (h.Promedio + 24 * v.[Variación (kg)] / 288), 1)
    FROM (
        -- Promedio de cada mes en 2023–2025 (suma ÷ 3, cuenta los meses sin envíos como 0)
        SELECT pa.Pais, t.Mes, SUM(d.PesoNetoKg) / 3 AS Promedio
        FROM dbo.DetalleExportacion AS d
        JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
        JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
        JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
        WHERE t.Anio BETWEEN 2023 AND 2025
          AND t.Mes <= 6
        GROUP BY pa.Pais, t.Mes
    ) AS h
    -- Variación 2023–2025 de cada país (función del Objetivo 02): tendencia = variación ÷ 288
    JOIN dbo.fn_VariacionPeso(2023, 2025) AS v ON v.[País] = h.Pais
    LEFT JOIN (
        -- Peso real de cada mes de 2026
        SELECT pa.Pais, t.Mes, SUM(d.PesoNetoKg) AS Peso
        FROM dbo.DetalleExportacion AS d
        JOIN dbo.Embarque AS e  ON e.IdEmbarque = d.IdEmbarque
        JOIN dbo.Tiempo   AS t  ON t.IdTiempo   = e.IdTiempo
        JOIN dbo.Pais     AS pa ON pa.IdPais    = e.IdPais
        WHERE t.Anio = 2026
          AND t.Mes <= 6
        GROUP BY pa.Pais, t.Mes
    ) AS r ON r.Pais = h.Pais AND r.Mes = h.Mes;

    RETURN;
END
GO

-- Resumen del semestre por país, del pronóstico más preciso al menos preciso
CREATE FUNCTION dbo.fn_ComparacionSemestre2026 ()
RETURNS @Resumen TABLE (
    [Posición]        INT IDENTITY(1,1) PRIMARY KEY,
    [País]            NVARCHAR(50),
    [Estimado (kg)]   DECIMAL(18,3),
    [Real 2026 (kg)]  DECIMAL(18,3),
    [Diferencia (kg)] DECIMAL(18,3),
    [Diferencia (%)]  DECIMAL(7,1),
    [MAE (kg)]        DECIMAL(18,3),
    [MAPE (%)]        DECIMAL(7,1)
)
AS
BEGIN
    INSERT INTO @Resumen ([País], [Estimado (kg)], [Real 2026 (kg)], [Diferencia (kg)],
                          [Diferencia (%)], [MAE (kg)], [MAPE (%)])
    SELECT c.[País],
           SUM(c.[Estimado (kg)]),
           SUM(c.[Real 2026 (kg)]),
           SUM(c.[Real 2026 (kg)]) - SUM(c.[Estimado (kg)]),
           ROUND((SUM(c.[Real 2026 (kg)]) - SUM(c.[Estimado (kg)])) * 100 / SUM(c.[Estimado (kg)]), 1),
           AVG(ABS(c.[Diferencia (kg)])),                                         -- error absoluto medio mensual
           ROUND(AVG(ABS(c.[Diferencia (kg)]) * 100 / NULLIF(c.[Real 2026 (kg)], 0)), 1)  -- error % medio mensual
    FROM dbo.fn_ComparacionMensual2026() AS c
    GROUP BY c.[País]
    ORDER BY ABS(SUM(c.[Real 2026 (kg)]) - SUM(c.[Estimado (kg)])) / SUM(c.[Estimado (kg)]) ASC;

    RETURN;
END
GO

SELECT * FROM dbo.fn_ComparacionMensual2026() ORDER BY [País], [Mes];
SELECT * FROM dbo.fn_ComparacionSemestre2026();

-- Total de América del Norte
SELECT SUM([Estimado (kg)])  AS [Estimado (kg)],
       SUM([Real 2026 (kg)]) AS [Real 2026 (kg)],
       SUM([Real 2026 (kg)]) - SUM([Estimado (kg)]) AS [Diferencia (kg)],
       ROUND((SUM([Real 2026 (kg)]) - SUM([Estimado (kg)])) * 100 / SUM([Estimado (kg)]), 1) AS [Diferencia (%)]
FROM dbo.fn_ComparacionMensual2026();
