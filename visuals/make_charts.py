from pathlib import Path
import matplotlib.pyplot as plt

OUT = Path(__file__).resolve().parent
BLUE = "#426B8C"
ORANGE = "#D4873D"
TEAL = "#3E8C83"
MUTED = "#6B7280"
GRID = "#E5E9ED"
INK = "#202B36"

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 10,
    "axes.titlesize": 12,
    "axes.titleweight": "semibold",
    "axes.labelsize": 10,
    "text.color": INK,
    "axes.labelcolor": INK,
    "xtick.color": MUTED,
    "ytick.color": INK,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "axes.edgecolor": "#BAC3CC",
    "figure.facecolor": "white",
    "axes.facecolor": "white",
    "savefig.facecolor": "white",
})

def save(fig, filename):
    fig.savefig(OUT / filename, dpi=220, bbox_inches="tight")
    plt.close(fig)

# Period totals, including Netflix's Other Movies / Other Shows aggregates.
periods = ["2025 H2", "2026 H1"]
movies = [24.8145, 23.3102]
series = [71.3933, 74.3543]
movie_share = [25.79, 23.87]
series_share = [74.21, 76.13]
totals = [m + s for m, s in zip(movies, series)]

fig, ax = plt.subplots(figsize=(8.6, 5.3))
x = range(len(periods))
bars_movies = ax.bar(x, movies, width=0.56, color=BLUE, label="Movies")
bars_series = ax.bar(x, series, width=0.56, bottom=movies, color=ORANGE, label="Series")

for i, (m, s) in enumerate(zip(movies, series)):
    ax.text(i, m / 2, f"{m:.2f}B\n{movie_share[i]:.2f}%", ha="center", va="center",
            color="white", fontsize=9, fontweight="bold")
    ax.text(i, m + s / 2, f"{s:.2f}B\n{series_share[i]:.2f}%", ha="center", va="center",
            color="white", fontsize=9, fontweight="bold")
    ax.text(i, totals[i] + 2.1, f"{totals[i]:.2f}B total", ha="center", va="bottom",
            fontsize=10, fontweight="bold")

ax.set_title("Reported viewing hours by content type", loc="left", pad=16)
ax.text(0, 1.01, "Netflix six-month reports | total viewing increased 1.5%",
        transform=ax.transAxes, ha="left", va="bottom", color=MUTED, fontsize=9)
ax.set_ylabel("Viewing hours (billions)")
ax.set_xticks(list(x), periods)
ax.set_ylim(0, 108)
ax.grid(axis="y", color=GRID, linewidth=0.8)
ax.set_axisbelow(True)
ax.legend(handles=[bars_movies, bars_series], frameon=False, ncols=2,
          loc="upper left", bbox_to_anchor=(0, -0.14))
fig.text(0.01, 0.01, "Includes report aggregates for Other Movies and Other Shows.",
         ha="left", color=MUTED, fontsize=8)
fig.tight_layout(rect=(0, 0.04, 1, 0.96))
save(fig, "viewing-hours-by-period.png")

# Largest changes among exact content type + title + release date matches.
declines = [
    ("KPop Demon Hunters", -351.2),
    ("Happy Gilmore 2", -116.6),
    ("Wednesday: Season 2", -114.7),
    ("UNTAMED: Season 1", -84.5),
    ("My Oxford Year", -76.1),
]
gains = [
    ("Evil Influencer: The Jodi Hildebrandt Story", 24.9),
    ("ONE PIECE: Season 1", 15.8),
    ("Bridgerton: Season 3", 15.5),
    ("Bridgerton: Season 1", 15.4),
    ("Jeffrey Epstein: Filthy Rich", 15.4),
]

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(10.2, 7.4))
for ax, rows, color, title, limits in [
    (ax1, declines, BLUE, "Largest decreases", (-390, 0)),
    (ax2, gains, TEAL, "Largest increases", (0, 31)),
]:
    labels = [r[0] for r in rows]
    values = [r[1] for r in rows]
    y = list(range(len(rows)))
    ax.barh(y, values, color=color, height=0.62)
    ax.axvline(0, color="#8D98A3", linewidth=0.9)
    ax.set_yticks(y, labels)
    ax.invert_yaxis()
    ax.set_xlim(*limits)
    ax.set_title(title, loc="left", pad=7, fontsize=10)
    ax.grid(axis="x", color=GRID, linewidth=0.7)
    ax.set_axisbelow(True)
    for yi, value in zip(y, values):
        if value < 0:
            ax.text(value - 7, yi, f"{value:+.1f}", ha="right", va="center",
                    fontsize=9, color=INK)
        else:
            ax.text(value + 0.8, yi, f"{value:+.1f}", ha="left", va="center",
                    fontsize=9, color=INK)

fig.suptitle("Largest report-period view changes for repeat titles",
             x=0.08, y=0.99, ha="left", fontsize=13, fontweight="semibold")
fig.text(0.08, 0.955,
         "H1 2026 minus H2 2025 | millions of views | exact title, type and release-date matches",
         ha="left", color=MUTED, fontsize=9)
ax2.set_xlabel("Change in views (millions)")
fig.tight_layout(rect=(0, 0, 1, 0.93), h_pad=1.3)
save(fig, "repeat-title-view-changes.png")

# Selected earlier seasons and catalogue entries with higher H1 2026 views.
catalog = [
    ("ONE PIECE: Season 1", 5.7, 21.5),
    ("Bridgerton: Season 3", 7.7, 23.2),
    ("Bridgerton: Season 1", 8.3, 23.7),
    ("Bridgerton: Season 2", 6.8, 19.5),
    ("Queen Charlotte", 4.3, 12.9),
    ("The Night Agent: Season 2", 5.3, 13.4),
    ("The Night Agent: Season 1", 5.9, 13.4),
    ("Peaky Blinders: Season 1", 8.4, 13.9),
    ("Peaky Blinders: Season 2", 5.9, 10.0),
]
catalog.sort(key=lambda row: row[2] - row[1], reverse=True)

fig, ax = plt.subplots(figsize=(10.2, 6.4))
ys = list(range(len(catalog)))
for y, (title, h2, h1) in zip(ys, catalog):
    ax.plot([h2, h1], [y, y], color="#AAB4BE", linewidth=1.7, zorder=1)
    ax.scatter(h2, y, s=42, facecolor="white", edgecolor=BLUE, linewidth=1.8,
               label="2025 H2" if y == 0 else None, zorder=3)
    ax.scatter(h1, y, s=42, facecolor=ORANGE, edgecolor=ORANGE, linewidth=1.0,
               label="2026 H1" if y == 0 else None, zorder=3)
    ax.text(h2 - 0.45, y, f"{h2:.1f}", ha="right", va="center", fontsize=8, color=MUTED)
    ax.text(h1 + 0.45, y, f"{h1:.1f}", ha="left", va="center", fontsize=8, color=INK)

ax.set_yticks(ys, [row[0] for row in catalog])
ax.invert_yaxis()
ax.set_xlim(0, 28)
ax.set_xlabel("Report-period views (millions)")
ax.set_title("Selected returning titles gained views in H1 2026", loc="left", pad=16)
ax.text(0, 1.01, "Exact title, type and release-date matches | selected positive changes",
        transform=ax.transAxes, ha="left", va="bottom", color=MUTED, fontsize=9)
ax.grid(axis="x", color=GRID, linewidth=0.7)
ax.set_axisbelow(True)
ax.legend(frameon=False, ncols=2, loc="lower right")
fig.tight_layout(rect=(0, 0, 1, 0.96))
save(fig, "selected-returning-titles.png")
