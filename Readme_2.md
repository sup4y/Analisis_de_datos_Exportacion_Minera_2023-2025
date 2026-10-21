
# Análisis de las Exportaciones Peruanas de Cobre hacia América del Norte (2023–2025)

## 1. Descripción del proyecto

Este proyecto está orientado al análisis de las exportaciones peruanas de barras y perfiles de cobre refinado (subpartida 7407.10.00.00) con destino a los países de América del Norte, considerando información correspondiente al periodo 2023–2025.

El análisis parte de un conjunto de datos que reúne información de las operaciones comerciales, incluyendo fechas de embarque, empresas exportadoras, países de destino, puertos de salida, aduanas, cantidades y valores FOB. Esta información será utilizada para estudiar el comportamiento de las exportaciones y encontrar patrones relevantes dentro del periodo analizado.


**01. Preparación de la información**

Se realizará una revisión inicial del conjunto de datos para conocer su estructura, identificar posibles inconsistencias y determinar las variables que serán relevantes para el análisis.

**02. Limpieza y transformación**

Los datos serán depurados y transformados para garantizar su consistencia. Se tratarán valores faltantes, registros duplicados, formatos incorrectos y otros problemas que puedan afectar los resultados.

**03. Organización y consulta de los datos**

La información será estructurada en **SQL Server**, permitiendo organizar los datos y realizar consultas orientadas a las preguntas de negocio definidas para el proyecto.

**04. Análisis de las exportaciones**

Se estudiará la evolución de las exportaciones entre 2023 y 2025, considerando aspectos como el valor FOB, cantidad exportada, países de destino, empresas exportadoras y puertos de salida. También se buscará identificar tendencias y niveles de concentración.

**05. Presentación de resultados**

Los resultados obtenidos serán transformados en indicadores y visualizaciones mediante **Power BI**, desarrollando un dashboard que permita explorar la información de manera interactiva y facilitar la interpretación de los principales hallazgos.

En conjunto, el proyecto busca demostrar cómo un conjunto de datos de operaciones de exportación puede ser transformado, analizado y visualizado para obtener información que contribuya a una mejor comprensión del comportamiento de las exportaciones de cobre.

## 2. Problema de negocio

Las exportaciones de cobre hacia América del Norte involucran diferentes empresas, países de destino, puertos de salida y operaciones comerciales. La información generada por estas operaciones contiene múltiples variables que pueden dificultar una visión general del comportamiento de las exportaciones cuando se analiza de manera individual o sin una estructura adecuada.

La ausencia de un análisis consolidado puede dificultar la identificación de los principales mercados de destino, empresas exportadoras y puntos de salida, así como la evolución del valor y volumen exportado durante los diferentes periodos.

Por ello, surge la necesidad de analizar la información correspondiente al periodo 2023–2025 para identificar tendencias, variaciones y niveles de concentración en las exportaciones de cobre hacia América del Norte. Los resultados permitirán obtener una visión más clara del comportamiento comercial y generar información que sirva como base para una toma de decisiones basada en datos.

## 3. Preguntas de negocio

A partir del problema identificado, se plantean una serie de preguntas de negocio orientadas a comprender el comportamiento de las exportaciones de cobre hacia América del Norte durante el periodo 2023–2025. Estas preguntas permitirán determinar qué factores presentan mayor participación, cómo han evolucionado las exportaciones a través del tiempo y dónde se encuentran los principales mercados, empresas y puntos de salida.

El propósito es utilizar los datos disponibles para obtener información relevante sobre el comportamiento de las exportaciones. Las respuestas a estas preguntas servirán como base para definir los indicadores, análisis y visualizaciones que se desarrollarán durante el proyecto.


1. ¿Cuál fue el valor total de las exportaciones de cobre hacia América del Norte durante el periodo 2023–2025?

2. ¿Cómo evolucionó el valor de las exportaciones de cobre entre 2023 al 2025?

3. ¿Cuáles fueron los principales países de destino según el valor FOB exportado?

4. ¿Qué empresas exportadoras tuvieron la mayor participación en el valor total de las exportaciones?

5. ¿Cuáles fueron los principales puertos de salida utilizados para las exportaciones de cobre?

6. ¿Qué participación tuvieron los principales puertos en el valor total de las exportaciones?

7. ¿Cómo se distribuyeron las operaciones de exportación según el año y mes de embarque?

8. ¿Qué países, empresas y puertos presentaron los mayores cambios en su participación durante el periodo 2023–2025?

9. ¿Existe concentración de las exportaciones en determinados países, empresas o puertos de salida?

10. ¿Qué tendencias y patrones relevantes pueden identificarse en las exportaciones de cobre hacia América del Norte durante el periodo analizado?

11. ¿Cómo podría comportarse el valor de las exportaciones de cobre hacia América del Norte durante los próximos meses, considerando su comportamiento histórico?

12. ¿Qué valor de exportación podría esperarse para los próximos periodos a partir de las tendencias observadas entre 2023 y 2025?

13. ¿Qué países de destino podrían mostrar un mayor crecimiento en sus importaciones de cobre en los próximos periodos según su comportamiento histórico?

## 4. Objetivos

### 4.1 Objetivo general

Analizar el comportamiento de las exportaciones peruanas de barras y perfiles de cobre refinado hacia América del Norte durante el periodo 2023–2025, con el propósito de identificar tendencias, patrones, principales mercados, empresas y puntos de salida, así como generar estimaciones sobre su posible comportamiento futuro.

### 4.2 Objetivos específicos

* Analizar la evolución del valor y volumen de las exportaciones durante el periodo 2023–2025.
* Identificar los principales países de destino, empresas exportadoras y puertos de salida.
* Determinar la participación y concentración de los principales actores y mercados involucrados en las exportaciones.
* Identificar tendencias y patrones relevantes en el comportamiento de las exportaciones.
* Estimar el posible comportamiento futuro del valor de las exportaciones a partir de su comportamiento histórico.
* Generar información que facilite la interpretación de los resultados y contribuya a la toma de decisiones basada en datos.

## 5. Datos utilizados

Los datos utilizados en este proyecto fueron obtenidos de ADEX Data Trade, plataforma que proporciona información relacionada con el comercio exterior peruano.

El conjunto de datos corresponde a las operaciones de exportación de la subpartida arancelaria 7407.10.00.00, correspondiente a barras y perfiles de cobre refinado, con destino a los países de América del Norte durante el periodo comprendido entre 2023 y 2025.

La información contiene variables relacionadas con las operaciones de exportación, entre ellas:

* Fecha y año de embarque.
* Documento de exportación (DUA).
* Aduana.
* Región.
* Empresa exportadora.
* País de destino.
* Agente de aduana.
* Empresa de transporte.
* Almacén.
* Puerto de salida.
* Vía de transporte.
* Sector y subsector.
* Partida y descripción arancelaria.
* Descripción comercial.
* Valor FOB en dólares estadounidenses.
* Peso bruto y peso neto.
* Unidad de medida.
* Cantidad exportada.
* Indicadores de valor FOB respecto al peso y unidades.

## 6. Preparación , limpieza de datos y normalización de datos

## 6.1 DataSet Original
[📄 Dataset original de exportaciones de cobre 2023–2025](Excel/Reporte_-_Exportaciones_20260701174500_93_38235.xlsx)

## 6.2 DataSet Limpio
[📄 Dataset limpio de exportaciones de cobre 2023–2025](Excel/Reporte_-_Exportaciones_20260701174500_93_38235_Limpio.csv)

## 6.3 DataSet Normalizado
[📄 Dataset normalizado de exportaciones de cobre 2023–2025](Excel/Reporte_-_Exportaciones_20260701174500_93_38235_Normalizado.xls)


## 7. Desarrollo de las preguntas de negocio

1. ¿Cuál fue el valor total de las exportaciones de cobre hacia América del Norte durante el periodo 2023–2025?


![Tabla Dinámica](Imagenes/TablaDinamica-Pregunta01-Excel.png)

![Grafico Dinamico](Imagenes/GraficoDinamico-Pregunta01-Excel.png)


Durante el periodo 2023–2025, las exportaciones de cobre hacia América del Norte alcanzaron un valor acumulado de US$ 246,194,098.87. El valor exportado mostró una tendencia creciente, pasando de US$ 56,693,710.42 en 2023 a US$ 108,973,986.11 en 2025, siendo 2025 el año con mayor valor registrado.

2. ¿Cómo evolucionó el valor de las exportaciones de cobre entre 2023 al 2025?

3. ¿Cuáles fueron los principales países de destino según el valor FOB exportado?

4. ¿Qué empresas exportadoras tuvieron la mayor participación en el valor total de las exportaciones?

5. ¿Cuáles fueron los principales puertos de salida utilizados para las exportaciones de cobre?