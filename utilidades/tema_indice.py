"""Paleta y plantillas de gráficos del blog (plotly y matplotlib).

Uso en un post:
    from utilidades.tema_indice import PALETA, usar_plotly
    usar_plotly()          # deja la plantilla "indice" como predeterminada

Los gráficos de plotly usan fondo transparente y textos en gris medio, así que se
ven bien tanto en modo claro como en modo oscuro sin hacer nada más.
"""

PALETA = {
    "azul_profundo": "#1E4E8C",
    "azul_medio": "#4A90D9",
    "azul_claro": "#9CC3EB",
    "ambar": "#E39B2D",
    "verde_azulado": "#2E9C8F",
    "gris_pizarra": "#7A8799",
}
DATOS = list(PALETA.values())
SECUENCIAL = ["#EAF2FB", "#BFD7F2", "#7FAEE3", "#3B7DD0", "#1E4E8C", "#0E2A52"]
DIVERGENTE = ["#C27C0E", "#E8C27A", "#E8ECF2", "#7FAEE3", "#1E4E8C"]

_GRIS_TEXTO = "#7A8799"          # legible sobre fondo claro y oscuro
_REJILLA = "rgba(122,135,153,0.25)"
_FUENTE = 'system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif'


def usar_plotly():
    """Registra la plantilla 'indice' en plotly y la deja por defecto."""
    import plotly.graph_objects as go
    import plotly.io as pio

    eje = dict(automargin=True, gridcolor=_REJILLA, zerolinecolor=_REJILLA, linecolor=_REJILLA,
               tickfont=dict(color=_GRIS_TEXTO), title=dict(font=dict(color=_GRIS_TEXTO)))
    pio.templates["indice"] = go.layout.Template(
        layout=dict(
            colorway=DATOS,
            font=dict(family=_FUENTE, color=_GRIS_TEXTO, size=13),
            paper_bgcolor="rgba(0,0,0,0)",
            plot_bgcolor="rgba(0,0,0,0)",
            xaxis=eje, yaxis=eje,
            legend=dict(orientation="h", y=1.08, x=0, bgcolor="rgba(0,0,0,0)"),
            hoverlabel=dict(font=dict(family=_FUENTE)),
            margin=dict(l=10, r=10, t=50, b=10),
            colorscale=dict(sequential=SECUENCIAL, diverging=DIVERGENTE),
        )
    )
    pio.templates.default = "indice"


def estilo_matplotlib(modo="claro"):
    """Aplica colores del blog a matplotlib. modo: 'claro' u 'oscuro'."""
    import matplotlib as mpl
    from cycler import cycler

    texto = "#142033" if modo == "claro" else "#E6EBF2"
    suave = "#5A6678" if modo == "claro" else "#93A0B2"
    rejilla = "#D5DCE5" if modo == "claro" else "#2A3646"
    datos = DATOS if modo == "claro" else ["#6FA8F0", "#3B7DD0", "#BFD7F2", "#F0B44C", "#4CC2B3", "#93A0B2"]
    mpl.rcParams.update({
        "axes.prop_cycle": cycler(color=datos),
        "figure.facecolor": "none", "axes.facecolor": "none", "savefig.transparent": True,
        "text.color": texto, "axes.labelcolor": suave, "xtick.color": suave, "ytick.color": suave,
        "axes.edgecolor": rejilla, "axes.grid": True, "grid.color": rejilla, "grid.linewidth": 0.6,
        "axes.spines.top": False, "axes.spines.right": False,
        "axes.titleweight": "bold", "axes.titlelocation": "left",
    })
