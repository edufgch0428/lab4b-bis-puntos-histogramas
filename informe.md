# Informe — Puntos e histogramas: el piloto Express (Práctica 4b-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 22/12/2026

## Resumen ejecutivo

En el piloto Express analicé 120 registros de ventas de cuatro tiendas durante 30 días. Las ventas presentan dos concentraciones principales: una en días laborables y otra, más alta, en fines de semana. La mediana de ventas fue de $1 573,50 en días laborables y de $2 470,50 en fines de semana. Antes de ampliar el formato, gerencia debería considerar esta diferencia en el comportamiento de las ventas e investigar los días con ventas inusualmente bajas o altas.

## 1. Datos y verificación

| Verificación | Resultado |
|---|---|
| Registros totales |120 |
| Tiendas | 	4: Samborondón, Cumbayá, El Inca y El Batán|
| Días por tienda | 30 |
| Días laborables |   80 registros |
| Días de fin de semana | 40 registros |
| Valores faltantes | 0 |

La respectiva verificación coincide con: 4 tiendas × 30 días = 120 registros, y 80 laborables + 40 de fin de semana = 120 registros. Tener la misma cantidad de días por tienda permite comparar sus ventas sin que una tienda tenga ventaja por contar con más observaciones.

## 2. Tabla resumen

### Por tienda

| Tienda | n | Media (USD) | Mediana (USD) | Desv. est. (USD) | Mín. (USD) | Máx. (USD) |
|---|---:|---:|---:|---:|---:|---:|
|Samborondón | 30 | 2 115,33 | 1 858,00 | 547,47 |1 566,00 | 3 781,00 |
|Cumbayá | 30 |  1 999,33 | 1 780,00 | 456,50 | 1 445,00 | 2 738,00 |
|El Inca | 30 |1 788,97 | 1 589,50 | 440,37 | 1 274,00 | 2 558,00 |
|El Batán | 30  | 1 569,70 | 1 482,00 | 503,36 | 320,00 | 2 472,00 |

### Por tipo de día

| Tipo de día | n | Media (USD) | Mediana (USD) | Desv. est. (USD) | Mín. (USD) | Máx. (USD) |
|---|---:|---:|---:|---:|---:|---:|
| Laborable | 80| 1 583,09|1 573,50 | 242,69 | 1 025,00 | 2 534,00 |
| Fin de semana |40 | 2 438,82 | 2 470,50 | 473,28 |320,00 |3 781,00 |
| **Todos** | 120| 1 868,33| 1 731,50| 525,93 | 320,00|3 781,00 |

La tienda que presenta la mediana más alta es Samborondón, con $1 858,00. La diferencia entre las medianas de los días laborables y los fines de semana es de $897,00. Frente a los días atípicos, la medida más estable es la mediana, ya que es menos sensible a los valores extremadamente altos o bajos que la media.

## 3. Gráfico de puntos
![Ventas diarias por tienda](figuras/puntos_ventas_tienda.png)

Observé que Samborondón presentó la mediana más alta, con $1 858,00, además de registrar los valores más altos de ventas. Los puntos se concentraron principalmente en valores intermedios de cada tienda. También identifiqué valores que se alejaron del resto, como el máximo de $3 781,00 en Samborondón y el mínimo de $320,00 en El Batán.

![Ventas diarias por tipo de día](figuras/puntos_ventas_tipo_dia.png)

Las ventas de los días laborables tienden a concentrarse en valores inferiores a las de los fines de semana. Esta diferencia se refleja en sus medianas de $1 573,50 y $2 470,50, respectivamente. Sin embargo, existen ventas que se alejan del comportamiento habitual de cada grupo, como los $320,00 registrados durante un fin de semana.


**Reglas que debes aplicar:** un punto por observación · jitter reproducible · transparencia · tiendas ordenadas por mediana · título que diga qué se muestra · ejes con unidades.

## 4. Histogramas y elección de intervalos
### Histograma con 10 intervalos

![Histograma de 10 intervalos](figuras/hist_bins10.png)

### Histograma con 20 intervalos

![Histograma de 20 intervalos](figuras/hist_bins20.png)

### Histograma con 40 intervalos

![Histograma de 40 intervalos](figuras/hist_bins40.png)

| Bins | Lectura | Problema |
|---:|---|---|
| 10 | 	Observé la distribución general de las ventas, con un máximo de 42 registros en un intervalo.|Al tener pocos intervalos, se agruparon demasiados datos y se perdieron detalles. |
| 20 | 	Pude identificar mejor las concentraciones de ventas y los valores extremos, con un máximo de 26 registros.| Algunos intervalos quedaron vacíos, pero la distribución siguió siendo fácil de interpretar.|
| 40 |	Observé con mayor detalle cómo se distribuyeron las ventas, con un máximo de 15 registros. |Al utilizar muchos intervalos, aparecieron varias barras vacías o con pocos datos, dificultando la interpretación. |

**Bins elegidos:** 20 · **Justificación con conteos:** 

Elegí 20 intervalos porque permiten observar mejor la distribución de las ventas, con una frecuencia máxima de 26 registros, frente a los 42 registros de 10 intervalos y la mayor cantidad de barras vacías de 40 intervalos. También identifiqué que la media de $1 868,33 es mayor que la mediana de $1 731,50, debido a la influencia de las ventas más altas sobre la media.

## 5. Histograma por tipo de día

### Comparación de días laborables y fines de semana

![Histogramas por tipo de día](figuras/hist_por_tipo_dia.png)

Ambas gráficas adoptan una forma casi simétrica pero hay un pequeño detalle, por un diferencia tan corta en las mismas. Para la gráfica de los días Laborables, la media es mayor a la mediana, por lo tanto contiene una forma sesgada a la derecha. Por otra parte, la gráfica de los días de Fin de Semana consta con una mediana mayor a la media, por lo que tiene una forma sesgada hacia la izquierda. A su vez, la forma bimodal que presenta el histograma general es una propiedad de los días ya que mezclamos todos los registros en un solo histograma donde no se tiene detalles tan claros como al separarlos en dos tal y como en este apartado. 

## 6. Días atípicos

| Fecha | Día | Tienda | Tipo de día | Ventas (USD) | Explicación plausible |
|---|---|---|---|---:|---|
|15/11/2026 | Domingo| El Batán | Fin de semana | 320,00 | Posible cierre del local antes del horario establecido. |
| 21/11/2026| Sábado|Samborondón | Fin de semana | 3 781,00 | 	Posible promoción especial por evento local o mayor afluencia.|
|06/11/2026 |Viernes |Cumbayá | Laborable|2 534,00 | Posibles ofertas y promociones por aniversario del local.|

Observé que un valor puede parecer normal al analizar todas las ventas juntas, pero ser atípico dentro de su grupo, porque los días laborables y fines de semana tienen diferentes niveles de ventas. Por ejemplo, una venta de $2 534,00 puede parecer normal en el total, pero ser muy alta para un día laborable.

## 7. Interpretación para gerencia

Las ventas del piloto son generalmente mayores durante los fines de semana, mientras que Samborondón registra las mayores ventas y El Batán las menores. Se identificaron ventas inusualmente altas el 6 y 21 de noviembre, y muy bajas el 15 de noviembre. Antes de expandir el modelo de negocio, gerencia debería identificar los factores que explican estas diferencias y las causas de las ventas inusualmente altas o bajas.

