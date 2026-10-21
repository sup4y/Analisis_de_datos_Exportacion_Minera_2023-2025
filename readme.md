# Proyecto Data Science: Análisis de las exportaciones de cobre hacia América del Norte

- **Autor:** _Pendiente_
- **Fecha:** _Pendiente_
- **Fuente de datos:** ADEX Data Trade (fuente original: Aduanas – Perú)
- **Período analizado:** 2023–2025

---

## Resumen ejecutivo

_Pendiente: 3 a 5 hallazgos clave con cifras (se redacta al finalizar el informe)._

---

## 1. Introducción

El cobre constituye uno de los principales motores de las exportaciones peruanas y desempeña un papel fundamental en la economía nacional. Según el Ministerio de Energía y Minas (MINEM), este mineral, junto con el oro, lidera las exportaciones del país y concentra una participación superior al 30 % del valor total de los envíos nacionales, reflejando su relevancia para el comercio exterior y el crecimiento económico del Perú.

Dentro de este sector, la subpartida nacional 7407.10.00.00, correspondiente a barras y perfiles de cobre refinado, representa un producto de alto valor agregado utilizado como insumo estratégico en industrias como la construcción, la manufactura, la electromovilidad y las energías renovables. La creciente demanda de estos sectores ha fortalecido la importancia de los mercados de América del Norte, donde el cobre peruano forma parte de las cadenas internacionales de suministro.

En este contexto, el presente proyecto desarrolla un análisis exploratorio de datos (EDA) sobre las exportaciones peruanas de la subpartida 7407.10.00.00 hacia América del Norte durante el período 2023–2025. Mediante técnicas de análisis de datos y visualización, se busca identificar tendencias, variaciones temporales, principales mercados de destino y patrones comerciales que permitan comprender el comportamiento de estas exportaciones y generar información útil para la toma de decisiones basada en datos.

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

Estimar cuánto peso podría exportarse hacia cada país de América del Norte en los próximos meses, a partir del comportamiento observado durante el período 2023–2025, con el propósito de anticipar las necesidades de carga logística y prever los periodos de mayor demanda en las rutas comerciales.

---

## 3. Datos y metodología
### 3.1 Fuente de datos

La información fue obtenida de la plataforma ADEX Data Trade, que consolida los registros oficiales de Aduanas – Perú (SUNAT). El reporte se descargó con los siguientes filtros:

| Parámetro | Valor |
|---|---|
| Plataforma | ADEX Data Trade |
| Fuente original | Aduanas – Perú |
| Tipo de reporte | Exportaciones (Data Abril Definitivo) |
| Fecha de descarga | 01/07/2026 17:45 |
| Años | 2023, 2024, 2025 |
| Meses | Enero a diciembre |
| Continente de destino | América del Norte |
| Partida arancelaria | 7407100000 – Barras y perfiles de cobre refinado |

**Volumen de datos:**

| Año | Registros | DUA únicas |
|---|---:|---:|
| 2023 | 821 | 582 |
| 2024 | 1 099 | 765 |
| 2025 | 1 109 | 806 |
| **Total** | **3 029** | **2 139** |

- **Columnas:** 27
- **Rango de fechas de embarque:** 01/01/2023 – 31/12/2025
- **Valor FOB total:** US$ 246 194 098,87
- **Peso neto total:** 23 313 715,56 kg (≈ 23 314 t)

**Archivos de trabajo** (carpeta `Excel/`):

| Archivo | Contenido |
|---|---|
| `Reporte_-_Exportaciones_..._38235.xlsx` | Reporte original descargado de ADEX Data Trade |
| `Reporte_-_Exportaciones_..._38235 - Limpio.xlsx` | Base depurada (solo encabezado y registros) |
| `Reporte_-_Exportaciones_..._38235_Normalizado.xls` | Base estructurada en modelo de tabla de hechos y dimensiones |
| `Reporte_-_Exportaciones_..._38235_Preguntas.xlsx` | Tablas y gráficos dinámicos por objetivo |

### 3.2 Variables utilizadas

| # | Variable | Tipo | Descripción |
|---:|---|---|---|
| 1 | Año | Numérica (entero) | Año de embarque |
| 2 | Mes | Numérica (entero) | Mes de embarque (1–12) |
| 3 | Fecha de Embarque | Fecha (AAAAMMDD) | Fecha de embarque de la mercancía |
| 4 | DUA | Texto / identificador | Número de la Declaración Única de Aduanas |
| 5 | Aduana | Categórica | Aduana de salida (Marítima del Callao, Aérea del Callao) |
| 6 | Región | Categórica | Región de origen de la exportación |
| 7 | RUC | Texto / identificador | RUC de la empresa exportadora |
| 8 | Razón Social | Categórica | Nombre de la empresa exportadora |
| 9 | Continente | Categórica | Continente de destino |
| 10 | País | Categórica | País de destino (Estados Unidos, México, Canadá) |
| 11 | Agente de Aduana | Categórica | Agencia de aduanas que tramitó la DUA |
| 12 | Empresa de Transporte | Categórica | Empresa naviera o de transporte |
| 13 | Almacén | Categórica | Almacén o terminal de depósito temporal |
| 14 | Puerto | Categórica | Puerto registrado en la DUA |
| 15 | Vía de transporte | Categórica | Marítima o aérea |
| 16 | Sector | Categórica | Sector económico |
| 17 | Subsector | Categórica | Subsector económico |
| 18 | Partida | Texto / código | Subpartida arancelaria (7407100000) |
| 19 | Descripción Arancelaria | Texto | Descripción oficial de la partida |
| 20 | Descripción Comercial | Texto | Descripción declarada por el exportador |
| 21 | US$ FOB | Numérica (decimal) | Valor FOB en dólares |
| 22 | Peso Bruto (Kg.) | Numérica (decimal) | Peso bruto en kilogramos |
| 23 | Peso Neto (Kg.) | Numérica (decimal) | Peso neto en kilogramos |
| 24 | Unidad de Medida | Categórica | Unidad de la variable Cantidad |
| 25 | Cantidad | Numérica (decimal) | Cantidad declarada en la unidad de medida |
| 26 | FOB US$ / P. Neto (kg.) | Numérica (decimal) | Precio unitario por kilogramo neto |
| 27 | FOB US$ / Unidades | Numérica (decimal) | Precio unitario por unidad declarada |

**Perfil de las variables categóricas:**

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
| Campo **Puerto** vacío | 156 | _Pendiente_ |
| Campo **Empresa de Transporte** vacío | 34 | _Pendiente_ |
| Filas idénticas en todas sus columnas | 7 | _Pendiente_ |
| Registros con **US$ FOB = 0** | 4 | _Pendiente_ |
| **Unidad de Medida** mixta (toneladas, kilogramos, libras) | 34 no están en toneladas | _Pendiente_ |
| Una DUA con varios registros (series o ítems) | 3 029 registros / 2 139 DUA | _Pendiente_ |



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
| **Operación** | _Pendiente: definir si se cuenta por registro o por DUA única._ |
| **Valor FOB** | Valor de la mercancía puesta a bordo en el puerto de embarque, en US$. No incluye flete ni seguro internacional. |
| **Peso neto** | Peso de la mercancía sin embalaje, en kg. Es la medida homogénea de volumen exportado en el análisis. |
| **Peso bruto** | Peso de la mercancía con embalaje, en kg. |
| **Aduana** | Aduana peruana por la que salió la mercancía. |
| **Puerto** | Puerto registrado en la DUA. _Pendiente: confirmar si corresponde a destino o transbordo._ |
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



#### Conclusión del Objetivo 01

Las exportaciones peruanas de barras y perfiles de cobre refinado (partida 7407100000) hacia América del Norte muestran una alta concentración logística en pocos puertos. Durante 2023–2025, cinco puertos movilizaron el 88,46 % del valor FOB y los tres principales concentraron entre el 72,70 % y el 87,69 % cada año.

La estructura cambió en el período. Miami se consolidó como puerto principal: su participación subió de 35,02 % a 48,83 % y su valor exportado creció 167,8 %.Balboa perdió relevancia, de 40,44 % a 10,65 %. Guayaquil recuperó importancia en 2025 como segundo puerto (21,92 %).

Esta dependencia de pocos puertos, y en especial de Miami, implica un riesgo logístico: cualquier interrupción en ese puerto afectaría casi la mitad del valor exportado. Al mismo tiempo, la presencia de rutas alternativas como Guayaquil, Balboa y Manzanillo da cierta capacidad de redistribución. Además, el 10,72 % del valor FOB de 2024 sin puerto declarado muestra que se debe mejorar la calidad del registro de esta variable.

### Objetivo 02: Evolución del
 peso exportado por país de destino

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

#### Pregunta 03

**¿Qué meses o trimestres muestran mayor regularidad comercial?**

![TablaRegularidad](Imagenes/tabla_objetivo03_pregunta3_regularidad.png)

![TablaCuartiles](Imagenes/tabla_objetivo03_pregunta3_cuartiles.png)

![GraficoCajas](Imagenes/graficoCajas_objetivo03_pregunta3_mes.png)

![GraficoCajas](Imagenes/graficoCajas_objetivo03_pregunta3_trimestre.png)

**Respuesta:**

La regularidad se evaluó con dos medidas:

1. **Coeficiente de variación (CV)** de la participación mensual entre 2023, 2024 y 2025. Mide si el mes pesa lo mismo cada año.
2. **Rango intercuartílico (RIC)** del peso por registro, que se ve en los diagramas de cajas. Mide si los embarques del mes son de tamaño parecido.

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

- **Febrero** es el mes más regular. Tiene la participación más estable entre años (CV 4,2 %) y embarques de tamaño homogéneo (RIC 7 518 kg, el segundo más bajo).
- **Julio** combina regularidad media (CV 14,9 %) con embarques homogéneos (RIC 7 598 kg) y el mayor número de registros (350). Es un pico de demanda predecible.
- **Diciembre** es el mes menos regular: tiene el mayor CV (30,6 %), uno de los RIC más altos (10 331 kg) y la mayor cantidad de atípicos (14).
- **Septiembre** y **octubre** también tienen regularidad baja entre años. Octubre, sin embargo, tiene embarques de tamaño homogéneo (el menor RIC). Su irregularidad está en la cantidad total exportada, no en el tamaño de cada envío.
- **Por trimestre**, las cajas son muy parecidas (RIC entre 8 411 kg y 9 545 kg). El **T1** (enero–marzo) es el más homogéneo y el **T2** (abril–junio) el más disperso. El **T4** concentra la mayor cantidad de atípicos (22).
- En todos los meses, la mediana del peso por registro se mantiene entre 4 301 kg y 6 680 kg. El tamaño típico de un embarque no cambia mucho a lo largo del año: lo que varía es la cantidad de embarques y su volumen total.


#### Conclusión del Objetivo 03

Las exportaciones de barras y perfiles de cobre refinado hacia América del Norte presentan variaciones mensuales importantes y un patrón estacional moderado. Julio, mayo, enero y abril son picos recurrentes de demanda, con julio como el mes de mayor actividad (índice estacional 124,1). Octubre y noviembre son los valles del año, con noviembre como el mes de menor actividad (índice 72,8). El segundo trimestre concentra la mayor actividad y el cuarto trimestre la menor.

En cuanto a la regularidad, febrero es el mes más estable y predecible, tanto por su participación anual como por el tamaño de sus embarques. Diciembre, septiembre y octubre son los meses menos regulares. Diciembre destaca por su alta variabilidad y por concentrar la mayor cantidad de embarques atípicos. El tamaño típico de cada embarque se mantiene estable durante el año (mediana entre 4 301 kg y 6 680 kg), por lo que las variaciones mensuales responden principalmente al número de embarques y no a su tamaño.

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

#### Pregunta 01

**¿Qué empresas de transporte y almacenes participan con mayor frecuencia en los embarques de mayor valor, en comparación con el resto de embarques?**

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta1_transporte.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta1_transporte.png)

![TablaDinamica](Imagenes/tablaDinamica_objetivo04_pregunta1_almacen.png)

![GraficoDinamico](Imagenes/graficoDinamico_objetivo04_pregunta1_almacen.png)

**Respuesta:**

| Característica | Mayor valor | Resto | Diferencia |
|---|---:|---:|---:|
| **Transporte:** Citikold del Perú | 55,8 % | 33,7 % | **+22,1 pp** |
| Transporte: Maersk Line Perú | 21,6 % | 31,4 % | −9,8 pp |
| Transporte: Mediterranean Shipping Company | 5,4 % | 10,5 % | −5,1 pp |
| Transporte: Cosmos Agencia Marítima | 3,3 % | 1,8 % | +1,5 pp |
| **Almacén:** DP World Callao | 32,7 % | 22,6 % | **+10,1 pp** |
| **Almacén:** Maersk Logistics & Services | 48,7 % | 41,2 % | **+7,5 pp** |
| Almacén: APM Terminals Callao | 10,2 % | 19,3 % | −9,1 pp |
| Almacén: Tecnofil (almacén propio) | 0,9 % | 4,6 % | −3,7 pp |

- **Citikold del Perú** es la empresa de transporte más asociada a los envíos de mayor valor: participa en más de la mitad de ellos (55,8 %), frente a un tercio del resto (33,7 %).
- **Maersk Line** y **Mediterranean Shipping Company** tienen el comportamiento contrario: participan proporcionalmente más en los embarques de menor valor.
- Entre los almacenes, **DP World Callao** y **Maersk Logistics & Services** concentran juntos el 81,4 % de los embarques de mayor valor y están sobrerrepresentados en ese grupo.
- **APM Terminals Callao** y el almacén propio de **Tecnofil** se asocian más a los embarques del resto.
- Las empresas de **transporte aéreo** (Northern Air Cargo, Atlas Air, DHL, Air Canada) no participan en ningún embarque de mayor valor: los envíos aéreos son pequeños.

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
| Puerto: Guayaquil | 12,3 % | 13,1 % | −0,8 pp |
| Puerto: Manzanillo | 3,7 % | 9,2 % | −5,5 pp |
| Puerto: No declarado | 2,8 % | 5,6 % | −2,8 pp |
| Aduana: Marítima del Callao | 100,0 % | 98,2 % | +1,8 pp |
| Aduana: Aérea del Callao | 0,0 % | 1,8 % | −1,8 pp |

- **Miami** es el puerto de destino más asociado a los embarques de mayor valor: recibe el 55,4 % de ellos, frente al 34,9 % del resto.
- **Balboa** y **Manzanillo** se asocian más a los embarques de menor valor.
- **Guayaquil** tiene una participación casi igual en ambos grupos, por lo que no diferencia el valor del embarque.
- **Aduana:** todos los embarques de mayor valor salen por la **Marítima del Callao**. La aduana no diferencia a los grupos, porque casi todas las exportaciones (98,7 %) salen por ella. Los pocos envíos por la **Aérea del Callao** son siempre de menor valor.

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

#### Conclusión del Objetivo 04

Los embarques de mayor valor (el 25 % superior, con FOB mayor a US$ 177 295,91) presentan un perfil logístico diferenciado. Se concentran en la empresa de transporte Citikold del Perú, que participa en el 55,8 % de ellos frente al 33,7 % del resto, en los almacenes DP World Callao y Maersk Logistics & Services, y en el puerto de destino de Miami, que recibe el 55,4 % de los envíos de mayor valor frente al 34,9 % del resto. En cambio, Maersk Line, APM Terminals, Balboa y Manzanillo se asocian más a los embarques de menor valor. La aduana de salida no diferencia a los grupos, porque casi todas las exportaciones salen por la Marítima del Callao.

Los algoritmos de machine learning confirmaron este patrón. Las reglas de asociación (FP-Growth) identificaron que las combinaciones Citikold + DP World Callao + Miami y Citikold + Maersk Logistics + Miami son las más repetidas en los envíos de mayor valor, ya que reúnen más de la mitad del grupo, y aumentan entre 1,46 y 1,53 veces la probabilidad de un embarque de mayor valor. El árbol de decisión señaló al transportista Citikold como el factor de mayor influencia.

Sin embargo, el árbol de decisión tuvo un poder de predicción moderado, por lo que las características logísticas se asocian al valor del embarque pero no lo explican por completo. El valor depende principalmente del tamaño del envío. Para la cadena de suministro, la ruta Citikold → Miami a través de DP World Callao o Maersk Logistics es el canal logístico más relevante para los envíos de mayor valor, y su continuidad debe priorizarse en la planificación de las exportaciones.

## 5. Modelos predictivos

### Objetivo 05: Pronóstico de peso neto por país de destino

#### Variable objetivo y horizonte de pronóstico

_Pendiente_

#### Variables utilizadas

_Pendiente_

#### División de datos (entrenamiento / prueba)

_Pendiente_

#### Modelos evaluados

_Pendiente_

#### Métricas (MAE, RMSE)

_Pendiente_

#### Pronóstico por país

_Pendiente_

#### Interpretación

_Pendiente_

#### Limitaciones del modelo

_Pendiente_

---

## 6. Conclusiones

1. **Objetivo 01:** _Pendiente_
2. **Objetivo 02:** _Pendiente_
3. **Objetivo 03:** _Pendiente_
4. **Objetivo 04:** _Pendiente_
5. **Objetivo 05:** _Pendiente_

---

## 7. Recomendaciones

_Pendiente_

---

## 8. Limitaciones y trabajo futuro

_Pendiente_

---

## 9. Anexos

### Anexo A: Tablas completas

_Pendiente_

### Anexo B: Diccionario de datos

_Pendiente_

### Anexo C: Gráficos complementarios

_Pendiente_
