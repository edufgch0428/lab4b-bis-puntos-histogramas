
# practica_puntos_histogramas.py — Práctica guiada 4b-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_puntos_histogramas.py
#
# Requiere: pandas, numpy, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib.lines import Line2D

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_express.csv en `ventas`
    #         Imprime shape, dtypes y las primeras filas.
    #         Pista: pd.read_csv("data/ventas_express.csv")
    # ------------------------------------------------------------------
    ventas = pd.read_csv("data/ventas_express.csv")
    print(ventas.shape)
    print(ventas.dtypes)
    print(ventas.head(5))
    print("=======================================================================")
    print(ventas.isna().sum())
    # ------------------------------------------------------------------
    # TODO 2: tablas resumen por tienda y por tipo_dia
    #         Columnas: count, mean, median, std, min, max.
    #         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
    #         Pista: ventas.groupby("tienda")["ventas"].agg([...])
    # ------------------------------------------------------------------
    print("====== TABLA RESUMEN POR TIENDA ======")
    resumen_tienda = round(ventas.groupby('tienda')['ventas'].agg(['count', 'mean', 'median', 'std', 'min', 'max']), 2).reset_index()
    print(resumen_tienda)

    print("====== TABLA RESUMEN POR TIPO DE DIA ======")
    resumen_tipo = round(ventas.groupby('tipo_dia')['ventas'].agg(['count', 'mean', 'median', 'std', 'min', 'max']), 2).reset_index()
    print(resumen_tipo)

    print("====== VERIFICACION DE REGISTROS ======")
    print("Total de registros:", len(ventas))
    print("Registros por tienda:", resumen_tienda['count'].tolist())
    print("Registros por tipo de día:", resumen_tipo['count'].tolist())
    print("=======================================================================")

    # ------------------------------------------------------------------
    # TODO 3: gráfico de puntos por tienda
    #         - Ordena las tiendas por mediana descendente.
    #         - Un punto por observación: ax.scatter(x + jitter, ventas)
    #         - Jitter reproducible: rng = np.random.default_rng(7)
    #           jitter = rng.uniform(-0.16, 0.16, size=len(ventas))
    #         - Marca la mediana de cada tienda con un segmento dorado (ax.hlines).
    #         - Título, xlabel "Tienda", ylabel "Ventas diarias (USD)", ylim (0, 4000).
    #         - Leyenda con la mediana; guardar "puntos_ventas_tienda".
    # ------------------------------------------------------------------
    orden = ventas.groupby('tienda')['ventas'].median().sort_values(ascending = False).index.tolist()

    posicion = {tienda: i for i, tienda in enumerate(orden)}
    x = ventas['tienda'].map(posicion).to_numpy(dtype = float)

    rng = np.random.default_rng(7)
    jitter = rng.uniform(-0.16, 0.16, size = len(ventas))

    fig, ax = plt.subplots(figsize = (7, 4))
    ax.scatter(x+jitter, ventas['ventas'], s = 30, color = '#8a6d1f', alpha = 0.65, edgecolor = "#205080", linewidth = 0.4)

    for i, tienda in enumerate(orden):
        median = ventas[ventas['tienda'] == tienda]['ventas'].median()
        ax.hlines(median, i - 0.25, i + 0.25, color = '#8a6d1f', linewidth = 3, label='Mediana' if i == 0 else None)

    ax.set_xticks(range(len(orden)))
    ax.set_xticklabels(orden)
    ax.set_title("Ventas diarias por tienda - piloto express (30 días)")
    ax.set_xlabel('Tienda')
    ax.set_ylabel('Ventas diarias (USD)')
    ax.set_ylim(0,4000)
    ax.legend()

    guardar(fig, "puntos_ventas_tienda")

    # ------------------------------------------------------------------
    # TODO 4: los mismos puntos, coloreados por tipo_dia
    #         - Un color por tipo de día (AZUL laborable, ORO fin de semana).
    #         - Leyenda con el título "Tipo de día"; mismo orden de tiendas y mismo jitter.
    #         - Guardar "puntos_ventas_tipo_dia".
    # ------------------------------------------------------------------
    orden = ventas.groupby('tienda')['ventas'].median().sort_values(ascending = False).index.tolist()
    posicion = {tienda: i for i, tienda in enumerate(orden)}
    x = ventas['tienda'].map(posicion).to_numpy(dtype = float)

    rng = np.random.default_rng(7)
    jitter = rng.uniform(-0.16, 0.16, size = len(ventas))

    colores = ventas['tipo_dia'].map({'Laborable': '#205080', 'Fin de semana': '#8a6d1f'})

    print("Ventas con puntos agrupados")
    fig, ax = plt.subplots(figsize = (7,4))
    ax.scatter(x+jitter, ventas['ventas'], s = 30, c=colores, alpha = 0.65, edgecolor = 'white', linewidth = 0.4)
    ax.set_xticks(range(len(orden)))
    ax.set_xticklabels(orden)
    ax.set_ylim(0, 4000)
    ax.set_title("Ventas diarias por tienda y tipo de dia")
    ax.set_xlabel('Tienda')
    ax.set_ylabel('Ventas diarias (USD)')
    ax.scatter([], [], c='#205080', label='Laborable')
    ax.scatter([], [], c='#8a6d1f', label='Fin de semana')
    ax.legend(title = 'Tipo de dia')

    guardar(fig, "puntos_ventas_tipo_dia")

    # ------------------------------------------------------------------
    # TODO 5: histogramas de 10 y 40 intervalos
    #         - Mismos límites en los dos: range=(ventas.min(), ventas.max()).
    #         - Título, xlabel "Ventas diarias (USD)", ylabel "Días", xlim (0, 4000).
    #         - Guardar "hist_bins10" y "hist_bins40".
    # ------------------------------------------------------------------
    valores = ventas['ventas']
    limites = (valores.min(), valores.max())

    for bins in (10, 40):
        fig, ax = plt.subplots(figsize = (7, 4))
        ax.hist(valores, bins = bins, range = limites, color = '#205080', edgecolor = 'white')
        ax.set_title(f'Distribucion de ventas diarias ({bins} intervalos)')
        ax.set_xlabel('Ventas diarias (USD)')
        ax.set_ylabel('Días')
        ax.set_xlim(0, 4000)

        guardar(fig, f"hist_bins{bins}")

    # ------------------------------------------------------------------
    # TODO 6: histograma elegido (20 intervalos) con media y mediana
    #         - ax.axvline para la media (línea sólida) y la mediana (discontinua).
    #         - Leyenda con los valores redondeados.
    #         - Guardar "hist_bins20".
    # ------------------------------------------------------------------
    valores = ventas['ventas']
    limites = (valores.min(), valores.max())
    media, mediana = (valores.mean(), valores.median())

    fig, ax = plt.subplots(figsize = (7,4))
    ax.hist(valores, bins = 20, range = limites, color = '#205080', edgecolor = 'white')
    ax.axvline(media, color = '#872116', linewidth = 1.8, label = f'Media: {media:,.0f} USD')
    ax.axvline(mediana, color = '#C4DE58', linewidth = 1.8, label = f'Mediana: {mediana:,.0f} USD', linestyle = '--')
    ax.set_title('Distribucion de ventas diarias (20 intervalos)')
    ax.set_xlabel("Ventas diarias (USD)")
    ax.set_ylabel("Dias")
    ax.set_xlim(0,4000)
    ax.legend()

    guardar(fig, "hist_bins20")

    # ------------------------------------------------------------------
    # TODO 7: histograma por tipo de día (dos paneles)
    #         - fig, axes = plt.subplots(1, 2, sharex=True, sharey=True)
    #         - Mismos bins (20) y el mismo range en los dos paneles.
    #         - Una línea vertical con la mediana de cada grupo.
    #         - Guardar "hist_por_tipo_dia".
    # ------------------------------------------------------------------
    limites = (ventas['ventas'].min(), ventas['ventas'].max())
    fig, axes = plt.subplots(1,2, figsize = (9,4), sharex = True, sharey = True)

    for ax, grupo, color in zip(axes, ['Laborable', 'Fin de semana'], ['#205080', '#8a6d1f']):
        datos = ventas.loc[ventas['tipo_dia'] == grupo, 'ventas']
        mediana = datos.median()
        media = datos.mean()
        ax.hist(datos, bins = 20, range = limites, color = color, edgecolor = 'white')
        ax.axvline(media, color = '#872116', linewidth = 1.2, label = f'Media: {media:,.0f} USD')
        ax.axvline(mediana, color = 'black', linewidth = 1.2, label = f'Mediana: {mediana:,.0f} USD', linestyle = '--')
        ax.set_title(f'{grupo} n = {len(datos)}')
        ax.set_xlabel("Ventas diarias (USD)")
        ax.set_xlim(0,4000)
        ax.legend()

    axes[0].set_ylabel('Días')

    guardar(fig, "hist_por_tipo_dia")

    # ------------------------------------------------------------------
    # TODO 8: verificación final
    #         - Imprime los conteos por bin para 10, 20 y 40
    #           (np.histogram con el mismo range).
    #         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
    #         - Confirma que hay 6 gráficos en figuras/.
    # ------------------------------------------------------------------
    print("====== CONTEOS POR INTERVALO ======")
    valores = ventas['ventas']
    limites = (valores.min(), valores.max())

    for bins in (10, 20, 40):
        conteos, bordes = np.histogram(valores, bins = bins, range = limites)
        print(f"Histograma con {bins} intervalos:")
        print(conteos)

    print("====== 3 VENTAS MAS BAJAS ======")
    print(ventas.nsmallest(3, 'ventas')[['fecha', 'tienda', 'ventas']])

    print("====== 3 VENTAS MAS ALTAS ======")
    print(ventas.nlargest(3, 'ventas')[['fecha', 'tienda', 'ventas']])

    print("====== VERIFICACION DE GRAFICOS ======")
    graficos = list(SALIDA.glob('*.png'))
    print("Cantidad de gráficos guardados:", len(graficos))

    if len(graficos) == 6:
        print("Se guardaron los 6 gráficos correctamente")
    else:
        print("Revisar la cantidad de gráficos guardados")

    for grafico in sorted(graficos):
        print(grafico.name)

    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
