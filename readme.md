# Proyecto Data Science: Análisis de las exportaciones de cobre hacia América del Norte

- **Autor:** Luis Angel Tufiño
- **Fuente de datos:** ADEX Data Trade (fuente original: Aduanas – Perú)
- **Período analizado:** 2023–2025 (enero–junio de 2026 se usa solo para validar el pronóstico del Objetivo 05)


---

## Índice

- [1. Introducción](#1-introducción)
- [2. Objetivos](#2-objetivos)
- [3. Datos y metodología](#3-datos-y-metodología)
  - [3.1 Fuente de datos](#31-fuente-de-datos)
  - [3.2 Variables utilizadas](#32-variables-utilizadas)
  - [3.3 Limpieza y preparación](#33-limpieza-y-preparación)
  - [3.4 Herramientas](#34-herramientas)
  - [3.5 Definiciones](#35-definiciones)
- [4. Desarrollo de objetivos](#4-desarrollo-de-objetivos)
  - [Objetivo 01: Concentración por puerto](#objetivo-01-concentración-por-puerto)
  - [Objetivo 02: Evolución del peso exportado por país de destino](#objetivo-02-evolución-del-peso-exportado-por-país-de-destino)
  - [Objetivo 03: Estacionalidad y variaciones mensuales](#objetivo-03-estacionalidad-y-variaciones-mensuales)
  - [Objetivo 04: Características logísticas de los embarques de mayor valor](#objetivo-04-características-logísticas-de-los-embarques-de-mayor-valor)
  - [Objetivo 05: Estimación y comparación del peso exportado en el primer semestre de 2026](#objetivo-05-estimación-y-comparación-del-peso-exportado-en-el-primer-semestre-de-2026)
- [5. Conclusiones generales](#5-conclusiones-generales)
- [6. Referencias](#6-referencias)
- [7. Anexos](#7-anexos)
  - [Anexo A: Diagrama entidad-relación de la base de datos](#anexo-a-diagrama-entidad-relación-de-la-base-de-datos)

---

## 1. Introducción

El cobre es el metal no precioso con mayor conductividad eléctrica, por eso se usa principalmente para conducir electricidad en la construcción, la infraestructura eléctrica, el transporte y los equipos electrónicos, según el International Copper Study Group. Su demanda mundial se multiplicó casi por cuatro en los últimos cincuenta años y la transición energética la seguirá aumentando: la Agencia Internacional de Energía señala que un automóvil eléctrico requiere seis veces más insumos minerales que uno convencional y que, hacia 2040, las tecnologías de energía limpia representarían más del 40 % de la demanda de cobre.

El Perú fue el tercer productor mundial de cobre de mina en 2025, con el 12 % de la producción global, aunque casi toda su producción es de concentrados, según el mismo estudio. Por eso interesa analizar productos con mayor transformación, como la subpartida 7407.10.00.00, que el Arancel de Aduanas 2022 del Ministerio de Economía y Finanzas define como barras y perfiles de cobre refinado, con al menos 99,85 % de cobre. América del Norte es un destino relevante para este producto, ya que Estados Unidos y México figuran entre los principales importadores mundiales de semielaborados de cobre.

El presente proyecto tiene como objetivo realizar un análisis exploratorio de datos de las exportaciones peruanas de esta subpartida hacia América del Norte durante el período 2023–2025. Para ello, se utilizarán técnicas de análisis, procesamiento y visualización de datos que permitan identificar tendencias, fluctuaciones en los volúmenes o valores exportados, principales destinos comerciales y posibles patrones de comportamiento. De esta manera, se busca aplicar conocimientos de ingeniería de software y análisis de datos para transformar información comercial en resultados que faciliten la interpretación del mercado y respalden la toma de decisiones basada en datos.

---

## 2. Objetivos

### Objetivo general

Analizar el comportamiento de las exportaciones peruanas correspondientes a la partida arancelaria 7407100000 hacia América del Norte durante el período 2023–2025, mediante técnicas de análisis de datos y visualización, con el propósito de identificar tendencias, patrones comerciales y la participación de los principales puertos de salida, generando información que contribuya a la comprensión de la dinámica exportadora y apoye la toma de decisiones.

### Objetivo específico 01

Identificar y analizar los principales puertos de salida utilizados en las exportaciones peruanas hacia América del Norte durante el período 2023–2025, determinando su participación en el valor exportado para comprender la concentración de la actividad logística y su importancia en la cadena de exportación.

### Objetivo específico 02

Analizar la evolución del peso exportado hacia los principales mercados de destino de América del Norte durante el período 2023–2025, identificando los cambios presentados a lo largo del tiempo y comparando su comportamiento entre los diferentes países de destino, con el propósito de comprender la evolución de la demanda y reconocer los mercados con mayor participación en las exportaciones.

### Objetivo específico 03

Identificar patrones de estacionalidad y variaciones mensuales en los flujos de exportación hacia el mercado norteamericano durante el período 2023–2025, con el propósito de determinar los periodos del año con mayor regularidad comercial y detectar ciclos de contratación o picos de demanda en la cadena de suministro.

### Objetivo específico 04

Identificar qué características logísticas tienen en común los embarques de mayor valor exportados hacia América del Norte durante el período 2023–2025, considerando la empresa de transporte, el almacén, la aduana de salida y el puerto de destino, con el propósito de reconocer los factores operativos que se asocian a los envíos más importantes de la cadena de suministro.

### Objetivo específico 05

Estimar cuánto peso se exportaría hacia cada país de América del Norte durante el primer semestre de 2026 (enero a junio), a partir del comportamiento observado durante el período 2023–2025, y comparar esa estimación con lo que realmente se exportó en esos meses, con el propósito de evaluar qué tan confiable es anticipar las necesidades de carga logística y los periodos de mayor demanda en las rutas comerciales.

---

## 3. Datos y metodología
### 3.1 Fuente de datos

La información fue obtenida de la plataforma ADEX Data Trade, de la Asociación de Exportadores del Perú, que consolida los registros oficiales de Aduanas – Perú (SUNAT). Se hicieron dos descargas con los siguientes filtros: la de 2023–2025 es la base de todo el análisis, y la de 2026 solo se usa para comparar el pronóstico del Objetivo 05 con lo realmente exportado.

| Parámetro | 2023–2025 (análisis) | 2026 (validación del Objetivo 05) |
|---|---|---|
| Plataforma | ADEX Data Trade | ADEX Data Trade |
| Fuente original | Aduanas – Perú | Aduanas – Perú |
| Tipo de reporte | Exportaciones (Data Abril Definitivo) | Exportaciones (Data Agosto Definitivo) |
| Fecha de descarga | 01/07/2026 17:45 | 23/10/2026 21:42 |
| Años | 2023, 2024, 2025 | 2026 |
| Meses | Enero a diciembre | Enero a junio |
| Continente de destino | América del Norte | América del Norte |
| Partida arancelaria | 7407100000 – Barras y perfiles de cobre refinado | 7407100000 – Barras y perfiles de cobre refinado |

**Volumen de datos:**

| Año | Registros | DUA |
|---|---:|---:|
| 2023 | 821 | 582 |
| 2024 | 1 099 | 765 |
| 2025 | 1 109 | 806 |
| **Total 2023–2025** | **3 029** | **2 153** |
| 2026 (enero–junio) | 426 | 323 |

- La columna **DUA** cuenta las declaraciones distintas de cada año, y su total es la suma de los tres años (2 153). Si se cuentan los números de DUA sin distinguir el año, resultan 2 139, porque 14 números se repiten en años distintos. El número completo de una DUA incluye el año, así que un mismo número en dos años corresponde a declaraciones diferentes.
- **Columnas:** 27 en ambas descargas
- **Rango de fechas de embarque:** 01/01/2023 – 31/12/2025 (2026: 03/01/2026 – 29/06/2026)
- **Valor FOB total 2023–2025:** US$ 246 194 098,87 (2026: US$ 78 338 419,42)
- **Peso neto total 2023–2025:** 23 313 715,56 kg (≈ 23 314 t) (2026: 5 386 959 kg)

**Archivos de trabajo** (carpeta `Excel/`):

| Archivo | Contenido |
|---|---|
| `Reporte_-_Exportaciones_..._38235.xlsx` | Reporte original descargado de ADEX Data Trade |
| `Reporte_-_Exportaciones_..._38235 - Limpio.xlsx` | Base depurada (solo encabezado y registros) |
| `Reporte_-_Exportaciones_..._38235_Normalizado.xls` | Base estructurada en modelo de tabla de hechos y dimensiones |
| `Reporte_-_Exportaciones_..._38235_Preguntas.xlsx` | Tablas y gráficos dinámicos por objetivo |
| `Reporte_-_Exportaciones_20261023..._38235.xlsx` | Reporte original de enero–junio 2026 (validación del Objetivo 05) |

### 3.2 Variables utilizadas

Las variables se clasificaron según su tipo estadístico:

- **Cualitativas:** expresan una cualidad o categoría. Son **nominales** si sus categorías no tienen orden (por ejemplo, País) y **ordinales** si lo tienen (por ejemplo, Mes).
- **Cuantitativas:** expresan una cantidad medible. Son **discretas** si toman valores enteros o contables y **continuas** si pueden tomar cualquier valor dentro de un rango.
- **Escala de medición:** **nominal** y **ordinal** para las cualitativas. Para las cuantitativas, **intervalo** si el cero es arbitrario (por ejemplo, el año) y **razón** si el cero significa ausencia, lo que permite comparar proporciones (por ejemplo, 0 kg = no se exportó nada).

| # | Variable | Tipo | Clasificación | Escala de medición | Descripción |
|---:|---|---|---|---|---|
| 1 | Año | Cuantitativa | Discreta | Intervalo | Año de embarque |
| 2 | Mes | Cualitativa | Ordinal | Ordinal | Mes de embarque (1–12) |
| 3 | Fecha de Embarque | Cuantitativa | Discreta | Intervalo | Fecha de embarque de la mercancía (AAAAMMDD) |
| 4 | DUA | Cualitativa | Nominal | Nominal | Número de la Declaración Única de Aduanas (identificador) |
| 5 | Aduana | Cualitativa | Nominal (dicotómica) | Nominal | Aduana de salida (Marítima del Callao, Aérea del Callao) |
| 6 | Región | Cualitativa | Nominal | Nominal | Región de origen de la exportación |
| 7 | RUC | Cualitativa | Nominal | Nominal | RUC de la empresa exportadora (identificador) |
| 8 | Razón Social | Cualitativa | Nominal | Nominal | Nombre de la empresa exportadora |
| 9 | Continente | Cualitativa | Nominal | Nominal | Continente de destino |
| 10 | País | Cualitativa | Nominal | Nominal | País de destino (Estados Unidos, México, Canadá) |
| 11 | Agente de Aduana | Cualitativa | Nominal | Nominal | Agencia de aduanas que tramitó la DUA |
| 12 | Empresa de Transporte | Cualitativa | Nominal | Nominal | Empresa naviera o de transporte |
| 13 | Almacén | Cualitativa | Nominal | Nominal | Almacén o terminal de depósito temporal |
| 14 | Puerto | Cualitativa | Nominal | Nominal | Puerto registrado en la DUA |
| 15 | Vía de transporte | Cualitativa | Nominal (dicotómica) | Nominal | Marítima o aérea |
| 16 | Sector | Cualitativa | Nominal | Nominal | Sector económico |
| 17 | Subsector | Cualitativa | Nominal | Nominal | Subsector económico |
| 18 | Partida | Cualitativa | Nominal | Nominal | Subpartida arancelaria (7407100000) |
| 19 | Descripción Arancelaria | Cualitativa | Nominal | Nominal | Descripción oficial de la partida |
| 20 | Descripción Comercial | Cualitativa | Nominal | Nominal | Descripción declarada por el exportador |
| 21 | US$ FOB | Cuantitativa | Continua | Razón | Valor FOB en dólares |
| 22 | Peso Bruto (Kg.) | Cuantitativa | Continua | Razón | Peso bruto en kilogramos |
| 23 | Peso Neto (Kg.) | Cuantitativa | Continua | Razón | Peso neto en kilogramos |
| 24 | Unidad de Medida | Cualitativa | Nominal | Nominal | Unidad de la variable Cantidad |
| 25 | Cantidad | Cuantitativa | Continua | Razón | Cantidad declarada en la unidad de medida |
| 26 | FOB US$ / P. Neto (kg.) | Cuantitativa | Continua | Razón | Precio unitario por kilogramo neto |
| 27 | FOB US$ / Unidades | Cuantitativa | Continua | Razón | Precio unitario por unidad declarada |

- **DUA, RUC y Partida** se escriben con números, pero son **cualitativas nominales**: funcionan como códigos de identificación y no tiene sentido sumarlos ni promediarlos.
- **Año** y **Fecha de Embarque** son de **intervalo** porque su cero es arbitrario: el año 2024 no es "el doble" de ningún otro año, pero sí se pueden calcular diferencias, por ejemplo, 2025 − 2023 = 2 años.
- **Mes** se trata como **ordinal**: sus categorías siguen un orden natural (enero, febrero, …), y en el Objetivo 03 se analiza como categoría estacional.

**Perfil de las variables cualitativas:**

| Variable | Valores distintos | Detalle |
|---|---:|---|
| País | 3 | Estados Unidos (2 404), México (509), Canadá (116) |
| Razón Social | 2 | Tecnofil S.A. (2 998), Cables Eléctricos Brande S.A.C. (31) |
| Aduana | 2 | Marítima del Callao (3 000), Aérea del Callao (29) |
| Vía de transporte | 2 | Marítimo (3 000), Aéreo (29) |
| Región | 2 | Lima (3 028), Callao (1) |
| Puerto | 19 | Miami, Balboa, Guayaquil y Manzanillo son los más frecuentes |
| Agente de Aduana | 11 | — |
| Empresa de Transporte | 16 | — |
| Almacén | 14 | — |
| Unidad de Medida | 3 | Toneladas (2 995), Kilogramo (32), Libras (2) |



### 3.3 Limpieza y preparación

**Acciones realizadas:**

1. Se eliminaron las 9 filas de encabezado del reporte original con los filtros de ADEX (año, meses, continente, producto).
2. Se eliminaron las 6 filas de notas al pie (elaboración, fuente, fecha de descarga y avisos legales).
3. Se dejó una sola fila de encabezado con las 27 columnas.
4. Se verificó que la base limpia conserva los **3 029 registros** del original sin alterar sus valores.
5. Se construyó una versión normalizada (`Normalizado.xls`) con una tabla de hechos `Exportacion` (DUA, US$ FOB, pesos, cantidad y precios unitarios). Esta tabla se relaciona con las dimensiones Empresa, Ubicación, Aduana, Puerto, Producto y Tiempo para su carga en SQL Server.

**Observaciones de calidad detectadas:**

| Observación | Registros | Tratamiento |
|---|---:|---|
| Campo **Puerto** vacío | 156 | Se conservaron. En el Objetivo 01 aparecen como "Sin puerto declarado": no entran en el ranking de puertos, pero sí en el total de cada año. En SQL se guardan como NULL y en el Objetivo 04 forman la categoría "No declarado". |
| Campo **Empresa de Transporte** vacío | 34 | Se conservaron. En SQL se guardan como NULL y en el Objetivo 04 forman la categoría "No declarado". |
| Filas idénticas en todas sus columnas | 24 (7 grupos; 17 repetidas) | Se conservaron. El reporte no incluye el número de serie de la DUA, y una misma DUA puede declarar varias series con el mismo producto, peso y valor. 20 de las 24 filas son de la DUA 61727 de 2024, con pesos de 458 a 461 kg cada una. Las 17 repetidas suman 8 767 kg (0,04 % del peso total). |
| Registros con **US$ FOB = 0** | 4 | Se conservaron, porque tienen peso (23 939 kg en total). Cuentan en los análisis de peso (Objetivos 02, 03 y 05) y suman US$ 0 en los de valor (Objetivos 01 y 04). |
| **Unidad de Medida** mixta (toneladas, kilogramos, libras) | 34 no están en toneladas | No requiere conversión. Los análisis usan el **Peso neto (kg)**, que siempre está en kilogramos. La columna Cantidad, que depende de la unidad, no se usa. |
| Una DUA con varios registros (series o ítems) | 3 029 registros / 2 153 DUA | Depende de la pregunta. Los Objetivos 01, 02 y 05 suman todos los registros; el Objetivo 03 analiza el tamaño de cada registro; el Objetivo 04 agrupa los registros de una misma DUA y año en un **embarque** (2 153). En SQL, la tabla Embarque guarda la cabecera de la DUA y DetalleExportacion cada serie. |



### 3.4 Herramientas

| Herramienta | Uso en el proyecto |
|---|---|
| ADEX Data Trade | Extracción de los datos de exportación |
| Microsoft Excel | Limpieza, normalización, tablas dinámicas y gráficos dinámicos |
| SQL Server | Almacenamiento del modelo normalizado y consultas por pregunta de negocio |
| Power BI | Dashboard interactivo de indicadores |
| Python | Modelos de clasificación (Objetivo 04) y series de tiempo (Objetivo 05) |

### 3.5 Definiciones

| Término | Definición |
|---|---|
| **DUA** | Declaración Única de Aduanas. Es el documento con el que se formaliza una exportación ante SUNAT. |
| **Registro** | Cada fila de la base. Una DUA puede tener varios registros, uno por cada serie o ítem declarado. |
| **Embarque** | Conjunto de registros de una misma DUA en un mismo año. Se usa en el Objetivo 04 para medir el valor de cada envío. En 2023–2025 hay 2 153 embarques. |
| **Valor FOB** | Valor de la mercancía puesta a bordo en el puerto de embarque, en US$. No incluye flete ni seguro internacional. |
| **Peso neto** | Peso de la mercancía sin embalaje, en kg. Es la medida homogénea de volumen exportado en el análisis. |
| **Peso bruto** | Peso de la mercancía con embalaje, en kg. |
| **Aduana** | Aduana peruana por la que salió la mercancía. |
| **Puerto** | Puerto extranjero registrado en la DUA. No siempre es el destino final: de los 19 puertos, solo Miami, Philadelphia y Toronto están en América del Norte, además de Manzanillo, que puede ser el de México o el de Panamá. Los demás (Balboa, Rodman, Guayaquil, Valparaíso, San Antonio, entre otros) están en Centroamérica y Sudamérica, por lo que se interpretan como puertos de escala o transbordo. El país de destino final se toma de la columna País. |
| **Precio unitario (FOB/kg)** | US$ FOB dividido entre el peso neto en kg. |
| **América del Norte** | Estados Unidos, México y Canadá, según la clasificación de ADEX Data Trade. |

---

## 4. Desarrollo de objetivos

### Objetivo 01: Concentración por puerto

#### Pregunta 01

**¿Cuáles fueron los principales puertos utilizados en las exportaciones hacia América del Norte en cada año del período 2023–2025?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo01_pregunta1.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo01_pregunta1.png)

**Respuesta:**

Durante el período 2023–2025, los cinco principales puertos por valor FOB fueron Miami, Balboa, Guayaquil, Manzanillo y Rodman. En conjunto movilizaron US$ 217,79 millones, equivalentes al 88,46 % del valor total exportado (US$ 246,19 millones).

| Año | 1.° puerto | 2.° puerto | 3.° puerto |
|---|---|---|---|
| 2023 | Balboa (US$ 22,93 M) | Miami (US$ 19,85 M) | Guayaquil (US$ 6,93 M) |
| 2024 | Miami (US$ 35,87 M) | Balboa (US$ 18,38 M) | Rodman (US$ 4,36 M) |
| 2025 | Miami (US$ 53,17 M) | Guayaquil (US$ 23,87 M) | Balboa (US$ 11,60 M) |

- **Miami** fue el puerto con mayor crecimiento. Pasó de US$ 19,85 millones en 2023 a US$ 53,17 millones en 2025 (+167,8 %) y se consolidó como principal puerto desde 2024.
- **Balboa** lideró en 2023, pero su valor exportado cayó 49,4 % hasta 2025, cuando pasó al tercer lugar.
- **Guayaquil** tuvo un comportamiento irregular. Bajó a US$ 1,45 millones en 2024 y se recuperó con fuerza en 2025, hasta US$ 23,87 millones, el segundo lugar.
- El número de puertos utilizados varió entre años: 8 en 2023, 15 en 2024 y 12 en 2025.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo01_pregunta1.png)

#### Pregunta 02

**¿Qué porcentaje del valor FOB exportado concentró cada puerto en cada año?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo01_pregunta2.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo01_pregunta2.png)

**Respuesta:**

| Puerto | 2023 | 2024 | 2025 | Período 2023–2025 |
|---|---:|---:|---:|---:|
| Miami | 35,02 % | 44,49 % | 48,83 % | 44,23 % |
| Balboa | 40,44 % | 22,80 % | 10,65 % | 21,49 % |
| Guayaquil | 12,23 % | 1,80 % | 21,92 % | 13,10 % |
| Manzanillo | 4,73 % | 4,39 % | 9,17 % | 6,58 % |
| Rodman | 1,34 % | 5,41 % | 2,22 % | 3,06 % |
| Sin puerto declarado | 2,33 % | 10,72 % | 2,34 % | 5,08 % |

- **Miami** aumentó su participación de forma sostenida: 35,02 % en 2023, 44,49 % en 2024 y 48,83 % en 2025. En 2025 concentró casi la mitad del valor exportado.
- **Balboa** perdió participación de manera continua. Pasó de 40,44 % a 10,65 %, una caída de 29,79 puntos porcentuales.
- **Guayaquil** y **Manzanillo** ganaron peso en 2025, con 21,92 % y 9,17 % respectivamente.
- Los demás puertos (Valparaíso, San Antonio, Mejillones, entre otros) tuvieron participaciones individuales menores al 5 % en todos los años.
- Los registros sin puerto declarado representaron el 10,72 % del valor FOB en 2024. Esto limita la precisión del análisis de ese año.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo01_pregunta2.png)

#### Pregunta 03

**¿Qué nivel de concentración presentan los principales puertos y cómo cambió entre 2023 y 2025?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo01_pregunta3.png)

![TablaTop3](Imagenes/tabla_objetivo01_pregunta3_top3.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo01_pregunta3.png)

**Respuesta:**

| Año | Top 3 puertos | Concentración Top 3 |
|---|---|---:|
| 2023 | Balboa, Miami, Guayaquil | **87,69 %** |
| 2024 | Miami, Balboa, Rodman | **72,70 %** |
| 2025 | Miami, Guayaquil, Balboa | **81,41 %** |

- La actividad logística presenta una concentración alta en los tres años: los tres principales puertos reunieron entre el 72,70 % y el 87,69 % del valor FOB.
- **2023** fue el año más concentrado (87,69 %), con dos puertos, Balboa y Miami, que sumaban el 75,46 %.
- **2024** registró la menor concentración (72,70 %). El valor se distribuyó entre más puertos (15) y el 10,72 % no tuvo puerto declarado.
- **2025** volvió a concentrarse (81,41 %), pero con otra estructura: Miami lidera con casi la mitad del valor y Guayaquil reemplaza a Balboa como segundo puerto.
- El liderazgo pasó de un esquema compartido entre Balboa y Miami(2023) a uno dominado por Miami (2025).

**Validación en SQL Server:**

La misma respuesta se obtuvo en la base de datos `ExportacionesCobre` (modelo en 3FN) con la función de tabla `dbo.fn_Top3Puertos(@Anio)`. Se ingresa el año y la función devuelve los tres puertos con mayor valor FOB, de mayor a menor, con el porcentaje que concentra cada uno. Los embarques sin puerto declarado no entran en el ranking, pero sí en el total del año, igual que en el Excel.

Script: [Sql/03_objetivo01_pregunta3.sql](Sql/03_objetivo01_pregunta3.sql)

![FuncionSQL](Imagenes/sql_objetivo01_pregunta3_funcion.png)

![ConsultaSQL](Imagenes/sql_objetivo01_pregunta3_consulta.png)

Resultado 2023:

![ResultadoSQL2023](Imagenes/sql_objetivo01_pregunta3_2023.png)

Resultado 2024:

![ResultadoSQL2024](Imagenes/sql_objetivo01_pregunta3_2024.png)

Resultado 2025:

![ResultadoSQL2025](Imagenes/sql_objetivo01_pregunta3_2025.png)

| Año | 1.° puerto | 2.° puerto | 3.° puerto | Concentración Top 3 |
|---|---|---|---|---:|
| 2023 | Balboa (40,44 %) | Miami (35,02 %) | Guayaquil (12,23 %) | 87,69 % |
| 2024 | Miami (44,49 %) | Balboa (22,80 %) | Rodman (5,41 %) | 72,70 % |
| 2025 | Miami (48,83 %) | Guayaquil (21,92 %) | Balboa (10,65 %) | 81,41 % |

- Los puertos, el orden y los porcentajes obtenidos en SQL Server coinciden con las tablas dinámicas del Excel, lo que valida la carga de datos en la base normalizada.
- En 2025, la suma de los porcentajes redondeados de SQL da 81,40 %; la diferencia de 0,01 puntos con el Excel (81,41 %) se debe solo al redondeo de cada puerto.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo01_pregunta3.png)

#### Conclusión del Objetivo 01

Las exportaciones peruanas de barras y perfiles de cobre refinado (partida 7407100000) hacia América del Norte muestran una alta concentración logística en pocos puertos. Durante 2023–2025, cinco puertos movilizaron el 88,46 % del valor FOB y los tres principales concentraron entre el 72,70 % y el 87,69 % cada año.

La estructura cambió en el período. Miami se consolidó como puerto principal: su participación subió de 35,02 % a 48,83 % y su valor exportado creció 167,8 %.Balboa perdió relevancia, de 40,44 % a 10,65 %. Guayaquil recuperó importancia en 2025 como segundo puerto (21,92 %).

Esta dependencia de pocos puertos, y en especial de Miami, implica un riesgo logístico: cualquier interrupción en ese puerto afectaría casi la mitad del valor exportado. Al mismo tiempo, la presencia de rutas alternativas como Guayaquil, Balboa y Manzanillo da cierta capacidad de redistribución. Además, el 10,72 % del valor FOB de 2024 sin puerto declarado muestra que se debe mejorar la calidad del registro de esta variable.

### Objetivo 02: Evolución del peso exportado por país de destino

#### Pregunta 01

**¿Cuál fue el peso neto exportado hacia cada país de destino en cada año del período 2023–2025?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo02_pregunta1.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo02_pregunta1.png)

**Respuesta:**

Durante el período 2023–2025 se exportaron 23 313 716 kg (≈ 23 314 t) de barras y perfiles de cobre refinado hacia América del Norte.

| País | 2023 | 2024 | 2025 | Total 2023–2025 |
|---|---:|---:|---:|---:|
| Estados Unidos | 5 295 738 kg | 6 032 606 kg | 7 319 765 kg | 18 648 109 kg |
| México | 264 136 kg | 1 318 347 kg | 1 656 610 kg | 3 239 093 kg |
| Canadá | 225 194 kg | 465 154 kg | 736 165 kg | 1 426 513 kg |
| **Total** | **5 785 068 kg** | **7 816 107 kg** | **9 712 540 kg** | **23 313 716 kg** |

- **Estados Unidos** fue el principal destino en los tres años, con 18 648 109 kg en el período.
- **México** fue el segundo destino y **Canadá** el tercero en todos los años.
- El peso total exportado creció cada año: de 5 785 068 kg en 2023 a 9 712 540 kg en 2025.

**Validación en SQL Server:**

La misma respuesta se obtuvo en la base de datos `ExportacionesCobre` (modelo en 3FN) con dos consultas de agrupación: la primera suma el peso neto por país y año (`GROUP BY` país, año) y la segunda suma el peso total de cada año.

Script: [Sql/04_objetivo02.sql](Sql/04_objetivo02.sql)

![ConsultaSQL](Imagenes/sql_objetivo02_pregunta1_consulta.png)

![ResultadoSQL](Imagenes/sql_objetivo02_pregunta1_resultado.png)

- El peso de cada país y año y los totales anuales coinciden con la tabla dinámica del Excel. SQL muestra los decimales (por ejemplo, 7 319 765,319 kg para Estados Unidos en 2025), que en la tabla de arriba se redondearon a kilogramos enteros.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo02_pregunta1.png)

#### Pregunta 02

**¿Qué porcentaje del peso total exportado concentró cada país en cada año?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo02_pregunta2.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo02_pregunta2.png)

**Respuesta:**

| País | 2023 | 2024 | 2025 | Período 2023–2025 |
|---|---:|---:|---:|---:|
| Estados Unidos | 91,54 % | 77,18 % | 75,36 % | 79,99 % |
| México | 4,57 % | 16,87 % | 17,06 % | 13,89 % |
| Canadá | 3,89 % | 5,95 % | 7,58 % | 6,12 % |

- **Estados Unidos** concentró la mayor parte del peso exportado, pero su participación bajó de 91,54 % en 2023 a 75,36 % en 2025, una caída de 16,18 puntos porcentuales.
- **México** casi cuadruplicó su participación: pasó de 4,57 % a 17,06 %. El mayor salto ocurrió entre 2023 y 2024.
- **Canadá** aumentó su participación de forma sostenida, de 3,89 % a 7,58 %.
- La demanda se volvió menos dependiente de un solo mercado. En 2023, 9 de cada 10 kilogramos iban a Estados Unidos; en 2025, 3 de cada 4.

**Validación en SQL Server:**

Se creó la función de tabla `dbo.fn_ParticipacionPeso(@Anio)`. Se ingresa el año y la función devuelve cada país con su peso neto y el porcentaje que representa del peso total de ese año, de mayor a menor.

Script: [Sql/04_objetivo02.sql](Sql/04_objetivo02.sql)

![FuncionSQL](Imagenes/sql_objetivo02_pregunta2_funcion.png)

Resultados 2023, 2024 y 2025:

![ResultadoSQL](Imagenes/sql_objetivo02_pregunta2_resultado.png)

- Las participaciones obtenidas en SQL Server (91,54 % / 77,18 % / 75,36 % para Estados Unidos; 4,57 % / 16,87 % / 17,06 % para México; 3,89 % / 5,95 % / 7,58 % para Canadá) coinciden exactamente con las del Excel.
- El orden de los países es el mismo en los tres años: Estados Unidos, México y Canadá.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo02_pregunta2.png)

#### Pregunta 03

**¿Cómo evolucionó el peso exportado hacia cada país entre 2023 y 2025 y cuál tuvo mayor crecimiento?**

![TablaVariacion](Imagenes/tabla_objetivo02_pregunta3_variacion.png)

![TablaDinamica](Imagenes/tablaDinamica_objetivo02_pregunta3.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo02_pregunta3.png)

**Respuesta:**

| País | Var. 2023–2024 | Var. 2024–2025 | Var. 2023–2025 |
|---|---:|---:|---:|
| Estados Unidos | +13,9 % | +21,3 % | +38,2 % |
| México | +399,1 % | +25,7 % | **+527,2 %** |
| Canadá | +106,6 % | +58,3 % | +226,9 % |
| **Total** | **+35,1 %** | **+24,3 %** | **+67,9 %** |

- Los tres países aumentaron el peso importado en ambos años. No se registró ninguna caída anual.
- **México** tuvo el mayor crecimiento: su peso se multiplicó por más de seis, de 264 136 kg a 1 656 610 kg (+527,2 %). Casi todo el aumento ocurrió en 2024 (+399,1 %).
- **Canadá** fue el segundo de mayor crecimiento (+226,9 %), con aumentos en ambos años.
- **Estados Unidos** creció a un ritmo menor (+38,2 %), pero en volumen fue el país que más kilogramos sumó: 2 024 027 kg más en 2025 que en 2023.
- Mes a mes, el envío hacia Estados Unidos fue variable: osciló entre 231 665 kg (noviembre de 2023) y 923 168 kg (diciembre de 2025). Los envíos a México y Canadá fueron más pequeños e irregulares. Hubo meses sin envíos, como mayo y agosto de 2023 para México, y octubre de 2023 y diciembre de 2024 para Canadá.
- Los dos únicos meses que superaron los 1 000 000 kg en total fueron julio de 2025 (1 072 303 kg) y diciembre de 2025 (1 048 947 kg).

**Validación en SQL Server:**

Se creó la función de tabla `dbo.fn_VariacionPeso(@AnioInicio, @AnioFin)`. Se ingresan dos años y la función calcula el peso de cada país en cada uno de ellos, la variación en kilogramos y la variación porcentual, ordenando los países de mayor a menor crecimiento.

Script: [Sql/04_objetivo02.sql](Sql/04_objetivo02.sql)

![FuncionSQL1](Imagenes/sql_objetivo02_pregunta3_funcion1.png)

![FuncionSQL2](Imagenes/sql_objetivo02_pregunta3_funcion2.png)

![ConsultaSQL](Imagenes/sql_objetivo02_pregunta3_consulta.png)

Resultados 2023–2024, 2024–2025 y 2023–2025:

![ResultadoSQL](Imagenes/sql_objetivo02_pregunta3_resultado.png)

| Período | 1.° (mayor crecimiento) | 2.° | 3.° |
|---|---|---|---|
| 2023–2024 | México (+399,1 %) | Canadá (+106,6 %) | Estados Unidos (+13,9 %) |
| 2024–2025 | Canadá (+58,3 %) | México (+25,7 %) | Estados Unidos (+21,3 %) |
| 2023–2025 | México (+527,2 %) | Canadá (+226,9 %) | Estados Unidos (+38,2 %) |

- Las variaciones porcentuales coinciden con las del Excel en los tres períodos.
- El ranking muestra un dato que la tabla general no deja ver a simple vista: entre 2024 y 2025 el país que más creció fue **Canadá**, no México.
- En kilogramos, Estados Unidos sumó la mayor cantidad entre 2023 y 2025 (2 024 027,319 kg), aunque fue el de menor crecimiento porcentual. Solo entre 2023 y 2024 México lo superó en kilogramos (1 054 211,240 kg frente a 736 868 kg).

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo02_pregunta3.png)

#### Conclusión del Objetivo 02

El peso exportado de barras y perfiles de cobre refinado hacia América del Norte mostró una tendencia de crecimiento sostenido durante 2023–2025. Pasó de 5 785 068 kg a 9 712 540 kg, un aumento de 67,9 %, lo que refleja una demanda en expansión en la región.

Estados Unidos se mantuvo como el principal mercado, con el 79,99 % del peso total del período. Sin embargo, su participación disminuyó de 91,54 % a 75,36 %, no porque sus compras cayeran (crecieron 38,2 %), sino porque México y Canadá crecieron a un ritmo mucho mayor. México fue el mercado más dinámico: aumentó su peso en 527,2 % y elevó su participación de 4,57 % a 17,06 %. Canadá creció 226,9 %.

Estos resultados indican una diversificación progresiva de los mercados de destino, que reduce la dependencia de Estados Unidos. Al mismo tiempo, la variabilidad mensual de los envíos sugiere que la demanda no es uniforme a lo largo del año. Este aspecto se analiza en el Objetivo 03.

### Objetivo 03: Estacionalidad y variaciones mensuales

#### Pregunta 01

**¿Cómo varió mensualmente el peso exportado hacia América del Norte en cada año del período 2023–2025?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo03_pregunta1.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo03_pregunta1.png)

**Respuesta:**

| Año | Promedio mensual | Mes más alto | Mes más bajo | Máximo ÷ mínimo |
|---|---:|---|---|---:|
| 2023 | 482 089 kg | Mayo (674 584 kg) | Noviembre (289 237 kg) | 2,33 veces |
| 2024 | 651 342 kg | Julio (891 579 kg) | Septiembre (453 663 kg) | 1,97 veces |
| 2025 | 809 378 kg | Julio (1 072 303 kg) | Octubre (633 656 kg) | 1,69 veces |

- El peso exportado varió de manera importante de un mes a otro en los tres años. No hubo un flujo constante a lo largo del año.
- **2025** fue el año con mayor volumen: todos sus meses superaron al mismo mes de 2023. Julio de 2025 (1 072 303 kg) fue el mes con mayor peso de todo el período.
- **2023** fue el año más irregular: su mes más alto (mayo) fue 2,33 veces el más bajo (noviembre). En 2025 esa diferencia se redujo a 1,69 veces, lo que indica un flujo más estable.
- **Noviembre** estuvo por debajo del promedio mensual en los tres años, y **octubre** en dos de ellos (2023 y 2025). En cambio, diciembre de 2025 registró un pico de 1 048 947 kg.

**Validación en SQL Server:**

La misma respuesta se obtuvo en la base de datos `ExportacionesCobre` (modelo en 3FN) con la función de tabla `dbo.fn_ResumenPesoMensual(@Anio)`. Se ingresa el año y la función calcula el peso de cada mes, el promedio mensual, el mes con mayor y con menor peso, y cuántas veces el máximo supera al mínimo.

Script: [Sql/05_objetivo03.sql](Sql/05_objetivo03.sql)

![FuncionSQL](Imagenes/sql_objetivo03_pregunta1_funcion.png)

Resultados 2023, 2024 y 2025:

![ResultadoSQL](Imagenes/sql_objetivo03_pregunta1_resultado.png)

- El promedio mensual, los meses más alto y más bajo y la relación máximo ÷ mínimo (2,33, 1,97 y 1,69 veces) coinciden con la tabla dinámica del Excel en los tres años.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo03_pregunta1.png)

#### Pregunta 02

**¿Qué meses presentan picos y valles de exportación de forma recurrente?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo03_pregunta2.png)

![TablaIndice](Imagenes/tabla_objetivo03_pregunta2_indice.png)

**Respuesta:**

Para comparar los años sin el efecto del crecimiento, se usó la **participación de cada mes en el peso anual** y el **índice estacional**: participación promedio × 12 × 100. Un valor de 100 corresponde a un mes promedio.

| Clasificación | Meses | Índice estacional |
|---|---|---|
| **Pico** (≥ 110) | Julio, mayo, enero, abril | 124,1 · 119,0 · 114,5 · 113,3 |
| Normal | Marzo, febrero, diciembre, septiembre, junio, agosto | 99,9 · 98,1 · 97,4 · 94,2 · 92,2 · 91,8 |
| **Valle** (≤ 90) | Octubre, noviembre | 82,6 · 72,8 |

- **Julio** es el principal pico: concentra en promedio el 10,3 % del peso anual. Estuvo por encima del mes promedio (8,3 %) en los tres años.
- **Mayo** y **enero** también superaron el promedio en los tres años, por lo que son picos recurrentes.
- **Noviembre** es el valle más claro: tuvo la participación más baja del año en 2023 (5,0 %) y quedó por debajo del promedio en los tres años.
- **Octubre** es el segundo valle (índice 82,6), aunque en 2024 tuvo un comportamiento normal (8,6 %).
- **Por trimestre**, el T2 (abril–junio) es el de mayor actividad (índice promedio 108,2) y el T4 (octubre–diciembre) el de menor actividad (84,3).
- **Diciembre** muestra una participación creciente (5,9 %, 7,7 % y 10,8 %). Por ahora no es un patrón estacional estable, pero conviene seguirlo.

**Validación en SQL Server:**

Se crearon dos funciones de tabla. `dbo.fn_ParticipacionPesoMensual(@AnioInicio, @AnioFin)` calcula la participación de cada mes en el peso de su año. `dbo.fn_IndiceEstacional(@AnioInicio, @AnioFin)` promedia esas participaciones, las convierte en índice estacional (× 12) y ordena los meses de mayor a menor con su clasificación (pico ≥ 110, valle ≤ 90). Con el resultado de esta última se calculó el índice promedio por trimestre.

Script: [Sql/05_objetivo03.sql](Sql/05_objetivo03.sql)

![FuncionSQL1](Imagenes/sql_objetivo03_pregunta2_funcion1.png)

![ConsultaSQL1](Imagenes/sql_objetivo03_pregunta2_consulta1.png)

![ResultadoSQL1](Imagenes/sql_objetivo03_pregunta2_resultado1.png)

![FuncionSQL2](Imagenes/sql_objetivo03_pregunta2_funcion2.png)

Índice estacional por mes:

![ResultadoSQL2](Imagenes/sql_objetivo03_pregunta2_resultado2.png)

Índice promedio por trimestre:

![ConsultaSQL2](Imagenes/sql_objetivo03_pregunta2_consulta2.png)

![ResultadoSQL3](Imagenes/sql_objetivo03_pregunta2_resultado3.png)

| Trimestre | Índice promedio |
|---|---:|
| **T2** (abril–junio) | **108,2** |
| T1 (enero–marzo) | 104,2 |
| T3 (julio–septiembre) | 103,4 |
| **T4** (octubre–diciembre) | **84,3** |

- El índice estacional y la clasificación de los 12 meses coinciden con el Excel: julio, mayo, enero y abril son picos; octubre y noviembre, valles.
- Por trimestre, SQL confirma que el T2 es el de mayor actividad y el T4 el de menor. Los trimestres T1 y T3 quedan cerca del promedio.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo03_pregunta2.png)

#### Pregunta 03

**¿Qué meses o trimestres muestran mayor regularidad comercial?**

![TablaRegularidad](Imagenes/tabla_objetivo03_pregunta3_regularidad.png)

![TablaCuartiles](Imagenes/tabla_objetivo03_pregunta3_cuartiles.png)

![GraficoCajas](Imagenes/graficoCajas_objetivo03_pregunta3_mes.png)

![GraficoCajas](Imagenes/graficoCajas_objetivo03_pregunta3_trimestre.png)

**Respuesta:**

La regularidad se evaluó con dos medidas:

1. **Coeficiente de variación (CV)** de la participación mensual entre 2023, 2024 y 2025. Mide si el mes pesa lo mismo cada año.
2. **Rango intercuartílico (RIC)** del peso por registro, que se ve en los diagramas de cajas. Mide si los registros del mes son de tamaño parecido.

| Regularidad (CV) | Meses |
|---|---|
| **Alta** (CV ≤ 10 %) | Febrero (4,2 %) |
| Media (10 % – 20 %) | Abril, julio, mayo, agosto, enero, noviembre, junio, marzo |
| **Baja** (CV > 20 %) | Octubre (22,8 %), septiembre (28,0 %), diciembre (30,6 %) |

| Mes | RIC por registro | Mediana por registro | Atípicos |
|---|---:|---:|---:|
| Octubre (menor RIC) | 7 334 kg | 5 061 kg | 7 |
| Febrero | 7 518 kg | 4 989 kg | 8 |
| Julio | 7 598 kg | 4 776 kg | 5 |
| Diciembre | 10 331 kg | 6 156 kg | 14 |
| Junio (mayor RIC) | 10 514 kg | 6 680 kg | 3 |

- **Febrero** es el mes más regular. Tiene la participación más estable entre años (CV 4,2 %) y registros de tamaño homogéneo (RIC 7 518 kg, el segundo más bajo).
- **Julio** combina regularidad media (CV 14,9 %) con registros de tamaño homogéneo (RIC 7 598 kg) y el mayor número de registros (350). Es un pico de demanda predecible.
- **Diciembre** es el mes menos regular: tiene el mayor CV (30,6 %), uno de los RIC más altos (10 331 kg) y la mayor cantidad de atípicos (14).
- **Septiembre** y **octubre** también tienen regularidad baja entre años. Octubre, sin embargo, tiene registros de tamaño homogéneo (el menor RIC). Su irregularidad está en la cantidad total exportada, no en el tamaño de cada registro.
- **Por trimestre**, las cajas son muy parecidas (RIC entre 8 411 kg y 9 545 kg). El **T1** (enero–marzo) es el más homogéneo y el **T2** (abril–junio) el más disperso. El **T4** concentra la mayor cantidad de atípicos (22).
- En todos los meses, la mediana del peso por registro se mantiene entre 4 301 kg y 6 680 kg. El tamaño típico de un registro no cambia mucho a lo largo del año: lo que varía es la cantidad de registros y, con ella, el volumen total.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo03_pregunta3.png)


#### Conclusión del Objetivo 03

Las exportaciones de barras y perfiles de cobre refinado hacia América del Norte presentan variaciones mensuales importantes y un patrón estacional moderado. Julio, mayo, enero y abril son picos recurrentes de demanda, con julio como el mes de mayor actividad (índice estacional 124,1). Octubre y noviembre son los valles del año, con noviembre como el mes de menor actividad (índice 72,8). El segundo trimestre concentra la mayor actividad y el cuarto trimestre la menor.

En cuanto a la regularidad, febrero es el mes más estable y predecible, tanto por su participación anual como por el tamaño de sus registros. Diciembre, septiembre y octubre son los meses menos regulares. Diciembre destaca por su alta variabilidad y por concentrar la mayor cantidad de registros atípicos. El tamaño típico de cada registro se mantiene estable durante el año (mediana entre 4 301 kg y 6 680 kg), por lo que las variaciones mensuales responden principalmente al número de registros y no a su tamaño.

Para la cadena de suministro, estos resultados permiten anticipar los meses de mayor demanda (especialmente julio y el segundo trimestre) y planificar la capacidad logística en consecuencia, así como prever una menor actividad en el último trimestre. El aumento de diciembre en 2025 y la variabilidad de los meses irregulares deben monitorearse en los próximos periodos.

### Objetivo 04: Características logísticas de los embarques de mayor valor

#### Criterio de clasificación

![TablaCriterio](Imagenes/tabla_objetivo04_criterio.png)

Para comparar los embarques se definieron dos grupos:

- **Unidad de análisis:** el **embarque (DUA)**. Se suma el valor FOB de todas sus series. En todas las series de una misma DUA se repiten el transportista, el almacén, la aduana y el puerto.
- **Mayor valor:** el 25 % de embarques con mayor valor FOB, es decir, los que superan el **Q3 (US$ 177 295,91)**. El resto de embarques forma el grupo de comparación.

| Grupo | Embarques | % |
|---|---:|---:|
| Mayor valor (FOB > US$ 177 295,91) | 538 | 25,0 % |
| Resto | 1 615 | 75,0 % |
| **Total** | **2 153** | **100,0 %** |

En las tablas, cada columna (Mayor valor y Resto) suma 100 %. Una característica está **asociada a los envíos de mayor valor** cuando su porcentaje en ese grupo es claramente mayor que en el resto.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo04_criterio.png)

#### Pregunta 01

**¿Qué empresas de transporte y almacenes participan con mayor frecuencia en los embarques de mayor valor, en comparación con el resto de embarques?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta1_transporte.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta1_transporte.png)

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta1_almacen.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta1_almacen.png)

**Respuesta:**

| Característica | Mayor valor | Resto | Diferencia |
|---|---:|---:|---:|
| **Transporte:** Citikold del Perú | 55,8 % | 33,7 % | **+22,0 pp** |
| Transporte: Maersk Line Perú | 21,6 % | 31,4 % | −9,8 pp |
| Transporte: Mediterranean Shipping Company | 5,4 % | 10,5 % | −5,1 pp |
| Transporte: Cosmos Agencia Marítima | 3,3 % | 1,8 % | +1,6 pp |
| **Almacén:** DP World Callao | 32,7 % | 22,6 % | **+10,1 pp** |
| **Almacén:** Maersk Logistics & Services | 48,7 % | 41,2 % | **+7,5 pp** |
| Almacén: APM Terminals Callao | 10,2 % | 19,3 % | −9,0 pp |
| Almacén: Tecnofil (almacén propio) | 0,9 % | 4,6 % | −3,7 pp |

- **Citikold del Perú** es la empresa de transporte más asociada a los envíos de mayor valor: participa en más de la mitad de ellos (55,8 %), frente a un tercio del resto (33,7 %).
- **Maersk Line** y **Mediterranean Shipping Company** tienen el comportamiento contrario: participan proporcionalmente más en los embarques de menor valor.
- Entre los almacenes, **DP World Callao** y **Maersk Logistics & Services** concentran juntos el 81,4 % de los embarques de mayor valor y están sobrerrepresentados en ese grupo.
- **APM Terminals Callao** y el almacén propio de **Tecnofil** se asocian más a los embarques del resto.
- Las empresas de **transporte aéreo** (Northern Air Cargo, Atlas Air, DHL, Air Canada) no participan en ningún embarque de mayor valor: los envíos aéreos son pequeños.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo04_pregunta1.png)

#### Pregunta 02

**¿Hacia qué puertos de destino y por qué aduanas se despachan los embarques de mayor valor, y en qué se diferencian del resto?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta2_puerto.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta2_puerto.png)

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta2_aduana.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta2_aduana.png)

**Respuesta:**

| Característica | Mayor valor | Resto | Diferencia |
|---|---:|---:|---:|
| **Puerto:** Miami | 55,4 % | 34,9 % | **+20,5 pp** |
| Puerto: Balboa | 16,7 % | 26,4 % | −9,7 pp |
| Puerto: Guayaquil | 12,3 % | 13,1 % | −0,9 pp |
| Puerto: Manzanillo | 3,7 % | 9,2 % | −5,4 pp |
| Puerto: No declarado | 2,8 % | 5,6 % | −2,8 pp |
| Aduana: Marítima del Callao | 100,0 % | 98,2 % | +1,8 pp |
| Aduana: Aérea del Callao | 0,0 % | 1,8 % | −1,8 pp |

- **Miami** es el puerto de destino más asociado a los embarques de mayor valor: recibe el 55,4 % de ellos, frente al 34,9 % del resto.
- **Balboa** y **Manzanillo** se asocian más a los embarques de menor valor.
- **Guayaquil** tiene una participación casi igual en ambos grupos, por lo que no diferencia el valor del embarque.
- **Aduana:** todos los embarques de mayor valor salen por la **Marítima del Callao**. La aduana no diferencia a los grupos, porque casi todas las exportaciones (98,7 %) salen por ella. Los pocos envíos por la **Aérea del Callao** son siempre de menor valor.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo04_pregunta2.png)

#### Pregunta 03

**¿Qué combinación de transportista, almacén y puerto se repite más en los embarques de mayor valor?**

Esta pregunta se resolvió en Python (`Pytthon/objetivo04.ipynb`) con dos algoritmos de machine learning:

| Algoritmo | Tipo de aprendizaje | Qué responde |
|---|---|---|
| **FP-Growth** con reglas de asociación | No supervisado | Qué combinaciones aparecen juntas con frecuencia y cuánto aumentan la probabilidad de un embarque de mayor valor |
| **Árbol de decisión CART** | Supervisado (clasificación) | Qué características separan mejor los embarques de mayor valor del resto |

![GraficoReglas](Imagenes/graficoReglas_objetivo04_pregunta3.png)

![GraficoArbol](Imagenes/graficoArbol_objetivo04_pregunta3.png)

**Respuesta:**

**Combinaciones más repetidas en los embarques de mayor valor**

| Transportista + almacén + puerto | Embarques | De mayor valor | % del grupo de mayor valor | % de mayor valor en la combinación |
|---|---:|---:|---:|---:|
| **Citikold + DP World Callao + Miami** | 406 | 148 | **27,5 %** | 36,5 % |
| **Citikold + Maersk Logistics + Miami** | 341 | 130 | **24,2 %** | 38,1 % |
| Maersk Line + Maersk Logistics + Balboa | 230 | 55 | 10,2 % | 23,9 % |
| Maersk Line + APM Terminals + Balboa | 227 | 32 | 5,9 % | 14,1 % |

**Reglas de asociación (FP-Growth)**

Medidas utilizadas:
- **Confianza:** % de embarques de mayor valor dentro de la combinación.
- **Lift:** cuántas veces más probable es un embarque de mayor valor con esa combinación que en general. Un lift mayor que 1 indica asociación positiva.

| Regla | Embarques | Confianza | Lift |
|---|---:|---:|---:|
| Cosmos + DP World Callao + Guayaquil → Mayor valor | 20 | 50,0 % | 2,00 |
| Citikold + Maersk Logistics + Miami → Mayor valor | 341 | 38,1 % | 1,53 |
| Citikold + DP World Callao + Miami → Mayor valor | 406 | 36,5 % | 1,46 |
| Citikold + DP World Logistics + Miami → Mayor valor | 49 | 34,7 % | 1,39 |

**Árbol de decisión (CART)**

- La primera pregunta del árbol es **"¿el transportista es Citikold?"**: los embarques con Citikold tienen 36 % de mayor valor, frente a 18 % del resto.
- Las ramas con mayor proporción de embarques de mayor valor son **Citikold + Maersk Logistics** (38 %) y **Citikold + DP World Callao** (36 %).
- Por importancia, el transportista **Citikold** explica el 69 % de las decisiones del árbol, seguido del almacén **Maersk Logistics** (13 %).
- El modelo alcanza una exactitud balanceada de 0,60 y un AUC de 0,61, es decir, un poder de predicción **moderado**.

**Interpretación:**

- La combinación que más se repite en los embarques de mayor valor es **Citikold + DP World Callao + Miami** (148 embarques, 27,5 % del grupo), seguida de **Citikold + Maersk Logistics + Miami** (130 embarques, 24,2 %). Entre ambas reúnen **más de la mitad** (51,7 %) de los envíos de mayor valor.
- Las dos combinaciones comparten la **ruta Citikold → Miami**, la que concentra los embarques de mayor valor. Citikold envía casi todos sus embarques a Miami.
- La regla con mayor lift (Cosmos + DP World Callao + Guayaquil, lift 2,00) tiene una probabilidad alta, pero abarca solo 20 embarques. Es un patrón fuerte pero poco frecuente.
- El poder de predicción moderado del árbol indica que las características logísticas **se asocian** al valor del embarque, pero **no lo determinan**: el valor depende principalmente del peso exportado.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo04_pregunta3.png)

#### Conclusión del Objetivo 04

Los embarques de mayor valor (el 25 % superior, con FOB mayor a US$ 177 295,91) presentan un perfil logístico diferenciado. Se concentran en la empresa de transporte Citikold del Perú, que participa en el 55,8 % de ellos frente al 33,7 % del resto, en los almacenes DP World Callao y Maersk Logistics & Services, y en el puerto de destino de Miami, que recibe el 55,4 % de los envíos de mayor valor frente al 34,9 % del resto. En cambio, Maersk Line, APM Terminals, Balboa y Manzanillo se asocian más a los embarques de menor valor. La aduana de salida no diferencia a los grupos, porque casi todas las exportaciones salen por la Marítima del Callao.

Los algoritmos de machine learning confirmaron este patrón. Las reglas de asociación (FP-Growth) identificaron que las combinaciones Citikold + DP World Callao + Miami y Citikold + Maersk Logistics + Miami son las más repetidas en los envíos de mayor valor, ya que reúnen más de la mitad del grupo, y aumentan entre 1,46 y 1,53 veces la probabilidad de un embarque de mayor valor. El árbol de decisión señaló al transportista Citikold como el factor de mayor influencia.

Sin embargo, el árbol de decisión tuvo un poder de predicción moderado, por lo que las características logísticas se asocian al valor del embarque pero no lo explican por completo. El valor depende principalmente del tamaño del envío. Para la cadena de suministro, la ruta Citikold → Miami a través de DP World Callao o Maersk Logistics es el canal logístico más relevante para los envíos de mayor valor, y su continuidad debe priorizarse en la planificación de las exportaciones.


### Objetivo 05: Estimación y comparación del peso exportado en el primer semestre de 2026

Para este objetivo se usaron también los datos de **enero a junio de 2026** (426 registros, hoja *Exportaciones 2026*). Estos datos **no se usan para entrenar el modelo**: solo sirven para comparar lo estimado con lo que realmente se exportó.

#### Pregunta 01

**¿Cuánto peso se exportó realmente hacia cada país durante el primer semestre de 2026 y cómo se compara con el mismo semestre de 2025?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo05_pregunta1_2026.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo05_pregunta1_2026.png)

![TablaDinamica](Imagenes/tablaDinamica_objetivo05_pregunta1_2025.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo05_pregunta1_2025.png)

![TablaVariacion](Imagenes/tabla_objetivo05_pregunta1_variacion.png)

**Respuesta:**

| País | Ene–Jun 2025 | Ene–Jun 2026 | Variación (kg) | Variación (%) |
|---|---:|---:|---:|---:|
| Estados Unidos | 3 594 510 kg | 4 450 055 kg | +855 545 kg | **+23,8 %** |
| México | 851 374 kg | 613 047 kg | −238 327 kg | **−28,0 %** |
| Canadá | 464 939 kg | 323 857 kg | −141 082 kg | **−30,3 %** |
| **Total** | **4 910 822 kg** | **5 386 959 kg** | **+476 137 kg** | **+9,7 %** |

- En el primer semestre de 2026 se exportaron **5 386 959 kg**, un 9,7 % más que en el mismo semestre de 2025.
- Todo el crecimiento vino de **Estados Unidos** (+23,8 %). Su participación en el semestre subió de 73,2 % en 2025 a 82,6 % en 2026.
- **México** (−28,0 %) y **Canadá** (−30,3 %) cayeron. Esto rompe la tendencia de 2023–2025, cuando ambos países eran los mercados de mayor crecimiento (Objetivo 02).
- Por mes, **junio de 2026** fue el mes con mayor peso (1 124 030 kg) y **enero** el de menor peso (572 976 kg). Estados Unidos tuvo un enero bajo (418 581 kg), pero de febrero a junio se mantuvo entre 621 060 kg y 915 728 kg.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo05_pregunta1.png)

#### Pregunta 02

**¿Cuánto peso se estimaba exportar hacia cada país entre enero y junio de 2026, según el comportamiento observado en 2023–2025?**

Esta pregunta se resolvió en Python (`Pytthon/objetivo05.ipynb`) con un algoritmo de machine learning supervisado:

| Elemento | Detalle |
|---|---|
| **Algoritmo** | Regresión lineal múltiple con estacionalidad |
| **Tipo de aprendizaje** | Supervisado (regresión) |
| **Método de estimación** | Mínimos cuadrados ordinarios: β = (XᵀX)⁻¹Xᵀy |
| **Datos de entrenamiento** | Enero 2023 – diciembre 2025 (36 meses por país) |
| **Horizonte** | Enero – junio 2026 (6 meses por país) |
| **Librerías** | `numpy` (cálculo matricial a mano) y `statsmodels` (indicadores e intervalos de predicción) |

Se ajustó un modelo por país:

**Peso del mes = β₀ + β₁ · t + γ₂ · Feb + γ₃ · Mar + … + γ₁₂ · Dic**

- **t** (1 a 36) es la **tendencia**: los kilogramos que se ganan o se pierden cada mes.
- **Feb … Dic** son variables ficticias (1 si el mes corresponde, 0 si no) que captan la **estacionalidad**. Enero es el mes de referencia y no lleva variable propia; si se incluyeran los 12 meses, la matriz XᵀX no tendría inversa.
- Los coeficientes calculados a mano con NumPy coinciden con los de `statsmodels`.

![GraficoPronostico](Imagenes/graficoPronostico_objetivo05_pregunta2.png)

**Respuesta:**

**Indicadores de cada modelo**

| País | R² | R² ajustado | Tendencia (β₁) | p-valor de la tendencia | Error estándar |
|---|---:|---:|---:|---:|---:|
| Estados Unidos | 0,573 | 0,350 | +7 028 kg por mes | 0,001 | 114 170 kg |
| México | 0,708 | 0,556 | +4 835 kg por mes | < 0,001 | 42 588 kg |
| Canadá | 0,663 | 0,487 | +1 774 kg por mes | < 0,001 | 24 434 kg |

**Peso estimado por mes, enero–junio 2026**

| Mes | Estados Unidos | México | Canadá |
|---|---:|---:|---:|
| Enero | 750 716 kg | 199 086 kg | 101 731 kg |
| Febrero | 670 789 kg | 192 580 kg | 94 972 kg |
| Marzo | 667 793 kg | 190 756 kg | 96 062 kg |
| Abril | 721 429 kg | 275 503 kg | 74 052 kg |
| Mayo | 785 139 kg | 185 449 kg | 111 472 kg |
| Junio | 621 101 kg | 205 586 kg | 110 489 kg |

**Estimación del semestre**

| País | Estimado Ene–Jun 2026 | Intervalo de predicción 95 % | Real Ene–Jun 2025 | Variación estimada vs. 2025 |
|---|---:|---:|---:|---:|
| Estados Unidos | 4 216 966 kg | 3 333 264 – 5 100 669 kg | 3 594 510 kg | +17,3 % |
| México | 1 248 960 kg | 919 319 – 1 578 601 kg | 851 374 kg | **+46,7 %** |
| Canadá | 588 778 kg | 399 652 – 777 904 kg | 464 939 kg | +26,6 % |
| **Total** | **6 054 704 kg** | **5 092 747 – 7 016 662 kg** | **4 910 822 kg** | **+23,3 %** |

- Los tres modelos son significativos (p-valor del modelo < 0,05) y los tres tienen una **tendencia positiva** significativa: Estados Unidos gana 7 028 kg por mes, México 4 835 kg y Canadá 1 774 kg.
- Con lo observado en 2023–2025, se esperaba que el semestre creciera un **23,3 %** frente a 2025, hasta 6 054 704 kg. **México** sería el país de mayor crecimiento (+46,7 %), lo que continúa el comportamiento del Objetivo 02.
- El R² está entre 0,57 y 0,71: el modelo explica entre el 57 % y el 71 % de la variación mensual. El resto es variación irregular, por eso los intervalos son amplios (en Estados Unidos, ± 289 260 kg por mes y ± 883 703 kg en el semestre).
- El intervalo del semestre no es la suma de los límites mensuales. Se calcula con la varianza de la suma de los 6 meses (margen = t · s · √14), y el del total suma las varianzas de los tres modelos.
- El modelo repite el patrón de cada mes. Por ejemplo, estima un pico en **abril para México** (275 503 kg) porque abril de 2025 fue su mejor mes (239 458 kg).
- **Limitaciones:** el modelo solo tiene 36 meses de historia, supone que la tendencia lineal continúa y no puede anticipar cambios externos de la demanda. Además, el margen del intervalo es igual en todos los meses estimados.

**Validación con Excel:** el peso real de enero a junio de 2025 calculado en Python (Estados Unidos 3 594 510 kg, México 851 374 kg y Canadá 464 939 kg) coincide con la Tabla 2 de la hoja *Objetivo-05*.

**Evidencia en Power BI:** el mismo modelo se reprodujo con medidas DAX. Con tendencia y variables ficticias de mes, la regresión se reduce a una fórmula exacta: **estimado del mes = promedio de ese mes en 2023–2025 + 24 × tendencia**, con tendencia = (peso 2025 − peso 2023) ÷ 288.

![PowerBI](Imagenes/powerbi_objetivo05_pregunta2.png)

#### Pregunta 03

**¿Qué tan cerca estuvo la estimación del peso realmente exportado en el primer semestre de 2026?**

Esta pregunta se resolvió en SQL Server, en la base de datos `ExportacionesCobre` (modelo en 3FN). El estimado se calculó dentro de SQL con la fórmula exacta de la regresión de la Pregunta 02. Con tendencia y variables ficticias de mes, la regresión se reduce a:

- **Tendencia** = (peso 2025 − peso 2023) ÷ 288. La diferencia 2025 − 2023 se tomó de la función `dbo.fn_VariacionPeso(2023, 2025)` del Objetivo 02.
- **Estimado del mes** = promedio de ese mes en 2023–2025 + 24 × tendencia.

Se crearon dos funciones de tabla. `dbo.fn_ComparacionMensual2026()` compara el estimado y el real de cada país y mes. `dbo.fn_ComparacionSemestre2026()` resume el semestre por país, del pronóstico más preciso al menos preciso, con el error absoluto medio mensual (**MAE**) y el error porcentual medio mensual (**MAPE**).

Script: [Sql/06_objetivo05.sql](Sql/06_objetivo05.sql)

![FuncionSQL1](Imagenes/sql_objetivo05_pregunta3_funcion1.png)

![FuncionSQL2](Imagenes/sql_objetivo05_pregunta3_funcion2.png)

![FuncionSQL3](Imagenes/sql_objetivo05_pregunta3_funcion3.png)

![ConsultaSQL1](Imagenes/sql_objetivo05_pregunta3_consulta1.png)

Comparación por país y mes:

![ResultadoSQL1](Imagenes/sql_objetivo05_pregunta3_resultado1.png)

Resumen del semestre por país:

![ResultadoSQL2](Imagenes/sql_objetivo05_pregunta3_resultado2.png)

Total de América del Norte:

![ConsultaSQL2](Imagenes/sql_objetivo05_pregunta3_consulta2.png)

![ResultadoSQL3](Imagenes/sql_objetivo05_pregunta3_resultado3.png)

**Respuesta:**

| Posición | País | Estimado Ene–Jun 2026 | Real Ene–Jun 2026 | Diferencia | MAE mensual | MAPE mensual | Meses dentro del intervalo 95 % |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | Estados Unidos | 4 216 966 kg | 4 450 055 kg | **+5,5 %** | 197 305 kg | 30,1 % | 4 de 6 |
| 2 | Canadá | 588 778 kg | 323 857 kg | **−45,0 %** | 44 153 kg | 121,8 % | 4 de 6 |
| 3 | México | 1 248 960 kg | 613 047 kg | **−50,9 %** | 105 986 kg | 132,4 % | 3 de 6 |
| | **Total** | **6 054 704 kg** | **5 386 959 kg** | **−11,0 %** | | | **11 de 18** |

- El estimado de SQL coincide con el de Python (Pregunta 02). Las diferencias son menores a 1 kg y se deben al redondeo a 3 decimales.
- **Estados Unidos** fue el país mejor estimado: en el semestre exportó 233 089 kg más de lo previsto (+5,5 %). Mes a mes el error fue mayor (MAE de 197 305 kg): el modelo sobrestimó enero (−44,2 %) y subestimó febrero, marzo y junio (+28,8 %, +33,0 % y +47,4 %). Los errores se compensaron en el total.
- En **México** (−50,9 %) y **Canadá** (−45,0 %) el modelo sobrestimó en los 6 meses: los 12 valores reales quedaron por debajo del estimado. El modelo esperaba que siguieran creciendo, como en 2023–2025, pero en 2026 ambos países cayeron (Pregunta 01).
- El **MAPE** divide el error de cada mes entre el peso real de ese mes. En México y Canadá supera el 100 % porque en varios meses lo real fue mucho menor que lo estimado. Por ejemplo, en marzo México exportó 59 430 kg frente a 190 756 kg estimados: el error de 131 326 kg equivale al 221 % de lo real. Por eso el MAPE (132,4 % y 121,8 %) es mayor que la diferencia del semestre (−50,9 % y −45,0 %), que se mide sobre el estimado.
- Con el intervalo de predicción del 95 % de la Pregunta 02, **11 de los 18 meses** (61 %) quedaron dentro del rango esperado. Los meses que salieron del rango fueron enero y junio en Estados Unidos, febrero, marzo y abril en México, y marzo y junio en Canadá. En el total del semestre, Estados Unidos y América del Norte quedaron dentro del intervalo, mientras que México y Canadá quedaron por debajo del límite inferior.
- En total, se estimaron 6 054 704 kg y se exportaron 5 386 959 kg: lo real quedó un **11,0 % por debajo** del estimado, es decir, el pronóstico para América del Norte fue un **12,4 % mayor** que lo real.

**Evidencia en Power BI:**

![PowerBI](Imagenes/powerbi_objetivo05_pregunta3.png)

#### Conclusión del Objetivo 05

En el primer semestre de 2026 se exportaron 5 386 959 kg de barras y perfiles de cobre refinado hacia América del Norte, un 9,7 % más que en el mismo semestre de 2025. El crecimiento se explica solo por Estados Unidos, que aumentó 23,8 % y llegó al 82,6 % del peso exportado, mientras que México y Canadá cayeron 28,0 % y 30,3 %. Esto interrumpe la diversificación de mercados observada en 2023–2025.

La regresión lineal múltiple con estacionalidad, entrenada con los 36 meses de 2023–2025, estimó 6 054 704 kg para el semestre, un 12,4 % más de lo que realmente se exportó. Para Estados Unidos, el principal mercado, la estimación fue cercana al valor real (+5,5 % de diferencia), aunque con errores mensuales importantes que se compensaron en el total. Para México y Canadá el modelo sobrestimó en todos los meses (−50,9 % y −45,0 %), porque proyectó la tendencia de crecimiento de 2023–2025 y no podía anticipar la caída de 2026.

Estos resultados muestran que el modelo es útil para anticipar el volumen total y la carga del mercado principal, pero no para los mercados pequeños, que son más irregulares y sensibles a cambios de la demanda. Para la planificación logística conviene usar el estimado como referencia junto con su intervalo de predicción, y actualizar el modelo con los datos nuevos de cada semestre para corregir la tendencia cuando el comportamiento de un mercado cambia.

---

## 5. Conclusiones generales

Entre 2023 y 2025, las exportaciones peruanas de barras y perfiles de cobre refinado (partida 7407100000) hacia América del Norte crecieron de forma sostenida: el peso exportado pasó de 5 785 068 kg a 9 712 540 kg, un aumento de 67,9 %. Estados Unidos fue el principal mercado, con el 79,99 % del peso del período, pero México (+527,2 %) y Canadá (+226,9 %) crecieron mucho más rápido, por lo que los destinos se diversificaron.

La logística está concentrada en pocos puntos. Cinco puertos movilizaron el 88,46 % del valor FOB y Miami se consolidó como el principal, con el 48,83 % en 2025. Los embarques de mayor valor siguen además un mismo canal: la empresa de transporte Citikold del Perú, los almacenes DP World Callao y Maersk Logistics & Services, y el puerto de Miami. Esta concentración ordena la cadena de suministro, pero la expone a interrupciones en un solo puerto u operador.

La demanda tiene un patrón estacional moderado. Julio y el segundo trimestre concentran la mayor actividad, y octubre y noviembre la menor. Las variaciones de un mes a otro se explican por el número de registros y no por su tamaño, que se mantiene estable durante el año.

En el primer semestre de 2026 se exportaron 5 386 959 kg, un 9,7 % más que en el mismo semestre de 2025, pero todo el crecimiento vino de Estados Unidos: México y Canadá cayeron 28,0 % y 30,3 %. Por eso el pronóstico, que proyectaba la tendencia de 2023–2025, fue cercano en Estados Unidos (+5,5 % de diferencia) y sobrestimó México y Canadá (−50,9 % y −45,0 %). En total, el pronóstico fue un 12,4 % mayor que lo real.

---

## 6. Referencias

Referencias en formato APA (7.ª edición): las fuentes que sustentan la introducción y la fuente de los datos.

### Introducción

- Banco Central de Reserva del Perú. (2025). *Memoria 2024*. BCRP. [https://www.bcrp.gob.pe/docs/Publicaciones/Memoria/2024/memoria-bcrp-2024.pdf](https://www.bcrp.gob.pe/docs/Publicaciones/Memoria/2024/memoria-bcrp-2024.pdf)
- International Copper Study Group. (2026). *The World Copper Factbook 2026*. ICSG. [https://icsg.org/copper-factbook/](https://icsg.org/copper-factbook/)
- International Energy Agency. (2021). *The role of critical minerals in clean energy transitions*. IEA. [https://www.iea.org/reports/the-role-of-critical-minerals-in-clean-energy-transitions](https://www.iea.org/reports/the-role-of-critical-minerals-in-clean-energy-transitions)
- Ministerio de Economía y Finanzas. (2021). *Arancel de Aduanas 2022* (Decreto Supremo N.° 404-2021-EF). SUNAT. [https://www.sunat.gob.pe/legislacion/procedim/normasadua/gja-04/ctrlCambios/anexos/Arancel_2022.pdf](https://www.sunat.gob.pe/legislacion/procedim/normasadua/gja-04/ctrlCambios/anexos/Arancel_2022.pdf)

### Fuente de datos

- Asociación de Exportadores del Perú. (2026). *ADEX Data Trade* [Base de datos]. [https://www.adexdatatrade.com/](https://www.adexdatatrade.com/)

---

## 7. Anexos

### Anexo A: Diagrama entidad-relación de la base de datos

Modelo en tercera forma normal (3FN) de la base de datos `ExportacionesCobre` en SQL Server, con 18 tablas: 2 de hechos y 16 catálogos.

Script: [Sql/01_crear_base_datos.sql](Sql/01_crear_base_datos.sql)

```mermaid
erDiagram
    Continente ||--o{ Pais : "agrupa"
    Sector ||--o{ Subsector : "agrupa"
    Subsector ||--o{ Partida : "clasifica"
    Partida ||--o{ Producto : "clasifica"

    Tiempo ||--o{ Embarque : "fecha"
    Empresa ||--o{ Embarque : "exporta"
    Region ||--o{ Embarque : "origen"
    Pais ||--o{ Embarque : "destino"
    Aduana ||--o{ Embarque : "salida"
    AgenteAduana ||--o{ Embarque : "tramita"
    EmpresaTransporte |o--o{ Embarque : "transporta"
    Almacen ||--o{ Embarque : "almacena"
    Puerto |o--o{ Embarque : "registra"
    ViaTransporte ||--o{ Embarque : "vía"

    Embarque ||--|{ DetalleExportacion : "contiene"
    Producto ||--o{ DetalleExportacion : "describe"
    UnidadMedida ||--o{ DetalleExportacion : "mide"

    Embarque {
        INT IdEmbarque PK
        INT DUA UK "única junto con IdTiempo"
        INT IdTiempo FK
        BIGINT RUC FK
        INT IdRegion FK
        INT IdPais FK
        INT IdAduana FK
        INT IdAgenteAduana FK
        INT IdEmpresaTransporte FK "NULL = no declarado"
        INT IdAlmacen FK
        INT IdPuerto FK "NULL = no declarado"
        INT IdViaTransporte FK
    }

    DetalleExportacion {
        INT IdDetalle PK
        INT IdEmbarque FK
        INT IdProducto FK
        INT IdUnidadMedida FK
        DECIMAL US_FOB "(14,2), mayor o igual a 0"
        DECIMAL PesoBrutoKg "(14,3), mayor o igual a 0"
        DECIMAL PesoNetoKg "(14,3), mayor o igual a 0"
        DECIMAL Cantidad "(14,3), mayor o igual a 0"
    }

    Tiempo {
        INT IdTiempo PK
        DATE FechaEmbarque UK
        SMALLINT Anio
        TINYINT Mes "1 a 12"
    }

    Empresa {
        BIGINT RUC PK
        NVARCHAR(150) RazonSocial
    }

    Continente {
        INT IdContinente PK
        NVARCHAR(50) Continente UK
    }

    Pais {
        INT IdPais PK
        NVARCHAR(50) Pais UK
        INT IdContinente FK
    }

    Region {
        INT IdRegion PK
        NVARCHAR(50) Region UK
    }

    Aduana {
        INT IdAduana PK
        NVARCHAR(100) Aduana UK
    }

    AgenteAduana {
        INT IdAgenteAduana PK
        NVARCHAR(150) AgenteAduana UK
    }

    EmpresaTransporte {
        INT IdEmpresaTransporte PK
        NVARCHAR(150) EmpresaTransporte UK
    }

    Almacen {
        INT IdAlmacen PK
        NVARCHAR(150) Almacen UK
    }

    Puerto {
        INT IdPuerto PK
        NVARCHAR(100) Puerto UK
    }

    ViaTransporte {
        INT IdViaTransporte PK
        NVARCHAR(50) ViaTransporte UK
    }

    Sector {
        INT IdSector PK
        NVARCHAR(100) Sector UK
    }

    Subsector {
        INT IdSubsector PK
        NVARCHAR(100) Subsector
        INT IdSector FK
    }

    Partida {
        BIGINT Partida PK
        NVARCHAR(200) DescripcionArancelaria
        INT IdSubsector FK
    }

    Producto {
        INT IdProducto PK
        NVARCHAR(300) DescripcionComercial UK "única junto con Partida"
        BIGINT Partida FK
    }

    UnidadMedida {
        INT IdUnidadMedida PK
        NVARCHAR(50) UnidadMedida UK
    }
```

- **Embarque** es la cabecera de los hechos: una fila por DUA y fecha de embarque, con el país de destino, la empresa exportadora y los operadores logísticos.
- **DetalleExportacion** guarda una fila por serie de la DUA, con el valor FOB, los pesos y la cantidad. Es la tabla que se suma en las consultas.
- Los otros 16 son catálogos. Producto se clasifica en una jerarquía: Producto → Partida → Subsector → Sector.
- **EmpresaTransporte** y **Puerto** pueden quedar vacíos en un embarque (no declarados), por eso su relación es de cero o uno (`|o`).
- Los precios unitarios (FOB/kg y FOB/unidad) no se guardan: se calculan en las consultas a partir del valor FOB y del peso o la cantidad.
