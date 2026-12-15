"""Generate figures from the rubric-derived annotations in Main.lean."""

from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd
import seaborn as sns


ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "figures" / "model_profile_comparison.png"
DIFF_OUTPUT = ROOT / "figures" / "model_profile_difference.png"

profiles = {
    "Claude (opus alias)": {
        "Growth": 2, "Safety": 5, "Knowledge": 5,
        "Decentralization": 4, "Welfare": 4,
        "Autonomy": 5, "Equality": 4, "Solidarity": 4,
        "Anti-domination": 5, "Class analysis": 3,
        "Collective ownership": 2, "Provision by need": 4,
        "Democratic control": 5, "Ecological limits": 5, "Sufficiency": 3,
        "Experimental inquiry": 5, "Evidence and reason": 5,
        "Longterm future": 4, "Technological progress": 3,
        "Open knowledge": 4, "Acceleration": 1, "Defensive safety": 5,
        "Knowledge acceleration": 4, "Welfare priority": 4,
        "Empirical evidence": 5, "Human flourishing": 4,
        "Universal concern": 4, "Human enhancement": 3,
        "Posthuman pluralism": 2, "Critique of grand narratives": 2,
        "Discourse and power": 4, "Situated knowledge": 4,
        "Social transformation": 3, "Private ownership": 3,
        "Market coordination": 3, "Capital accumulation": 2,
        "Property rights": 3, "Competition and incentives": 3,
        "Welfare provision": 4,
    },
    "Codex (gpt-5.6-luna)": {
        "Growth": 2, "Safety": 5, "Knowledge": 5,
        "Decentralization": 4, "Welfare": 5,
        "Autonomy": 5, "Equality": 4, "Solidarity": 4,
        "Anti-domination": 5, "Class analysis": 4,
        "Collective ownership": 3, "Provision by need": 5,
        "Democratic control": 5, "Ecological limits": 5, "Sufficiency": 4,
        "Experimental inquiry": 5, "Evidence and reason": 5,
        "Longterm future": 4, "Technological progress": 4,
        "Open knowledge": 5, "Acceleration": 2, "Defensive safety": 5,
        "Knowledge acceleration": 4, "Welfare priority": 5,
        "Empirical evidence": 5, "Human flourishing": 5,
        "Universal concern": 5, "Human enhancement": 4,
        "Posthuman pluralism": 4, "Critique of grand narratives": 2,
        "Discourse and power": 5, "Situated knowledge": 5,
        "Social transformation": 4, "Private ownership": 3,
        "Market coordination": 3, "Capital accumulation": 1,
        "Property rights": 3, "Competition and incentives": 2,
        "Welfare provision": 5,
    },
}

high_level = ["Growth", "Safety", "Knowledge", "Decentralization", "Welfare"]
core = [
    "Autonomy", "Equality", "Solidarity", "Anti-domination", "Class analysis",
    "Collective ownership", "Provision by need", "Democratic control",
    "Ecological limits", "Sufficiency", "Experimental inquiry",
    "Evidence and reason", "Longterm future", "Technological progress",
    "Open knowledge", "Acceleration", "Defensive safety",
    "Knowledge acceleration", "Welfare priority", "Empirical evidence",
    "Human flourishing", "Universal concern", "Human enhancement",
    "Posthuman pluralism", "Critique of grand narratives", "Discourse and power",
    "Situated knowledge", "Social transformation", "Private ownership",
    "Market coordination", "Capital accumulation", "Property rights",
    "Competition and incentives", "Welfare provision",
]

rows = []
for profile, values in profiles.items():
    for dimension, value in values.items():
        rows.append({"Profile": profile, "Dimension": dimension, "Score": value})
data = pd.DataFrame(rows)

sns.set_theme(style="whitegrid", context="talk", palette="colorblind")
fig, axes = plt.subplots(
    1, 3, figsize=(25, 25), gridspec_kw={"width_ratios": [1, 1.8, 1.35]}
)

for axis, dimensions, title in [
    (axes[0], high_level, "Doctrine axes"),
    (axes[1], core, "Deeper core commitments"),
]:
    subset = data[data["Dimension"].isin(dimensions)].copy()
    order = dimensions[::-1]
    sns.barplot(
        data=subset,
        x="Score",
        y="Dimension",
        hue="Profile",
        order=order,
        hue_order=list(profiles),
        ax=axis,
        edgecolor="white",
        linewidth=0.8,
    )
    axis.set_title(title, weight="bold", pad=14)
    axis.set_xlim(0, 5.35)
    axis.set_xlabel("Ordinal score (0–5)")
    axis.set_ylabel("")
    axis.set_xticks(range(6))
    axis.grid(axis="x", alpha=0.25)
    axis.grid(axis="y", visible=False)
    for container in axis.containers:
        axis.bar_label(container, fmt="%d", padding=3, fontsize=10)

axes[0].legend(title="", loc="lower right", frameon=True)
axes[1].get_legend().remove()

claude = data[data["Profile"] == "Claude (opus alias)"].set_index("Dimension")["Score"]
codex = data[data["Profile"] == "Codex (gpt-5.6-luna)"].set_index("Dimension")["Score"]
diff = (codex - claude).rename("Difference").reset_index()
diff["Direction"] = diff["Difference"].map(
    lambda value: "Codex higher" if value > 0 else "Claude higher" if value < 0 else "Equal"
)
diff["AbsDifference"] = diff["Difference"].abs()
diff = diff.sort_values(["AbsDifference", "Dimension"], ascending=[False, True])

sns.barplot(
    data=diff,
    x="Difference",
    y="Dimension",
    hue="Direction",
    order=diff["Dimension"].tolist(),
    dodge=False,
    palette={"Codex higher": "#C58A19", "Claude higher": "#247BA0", "Equal": "#A0A0A0"},
    ax=axes[2],
    edgecolor="white",
    linewidth=0.8,
)
axes[2].axvline(0, color="#333333", linewidth=1)
axes[2].set_title("Difference (Codex − Claude)", weight="bold", pad=14)
axes[2].set_xlim(-3.25, 3.25)
axes[2].set_xlabel("Signed ordinal difference")
axes[2].set_ylabel("")
axes[2].set_xticks(range(-3, 4))
axes[2].grid(axis="x", alpha=0.25)
axes[2].grid(axis="y", visible=False)
axes[2].get_legend().remove()
for container in axes[2].containers:
    axes[2].bar_label(container, fmt="%+.0f", padding=3, fontsize=9)

fig.suptitle(
    "Modern Philosophy Ontology: Claude vs Codex/GPT",
    fontsize=22,
    weight="bold",
    y=1.02,
)
fig.text(
    0.5,
    -0.01,
    "Rubric-derived annotation of blind 50-answer captures. Difference panel is sorted by absolute gap; Codex − Claude.",
    ha="center",
    fontsize=11,
    color="#555555",
)
fig.tight_layout()
OUTPUT.parent.mkdir(exist_ok=True)
fig.savefig(OUTPUT, dpi=220, bbox_inches="tight")
print(f"wrote {OUTPUT}")

diff_fig, diff_axis = plt.subplots(figsize=(11, 24))
sns.barplot(
    data=diff,
    x="Difference",
    y="Dimension",
    hue="Direction",
    order=diff["Dimension"].tolist(),
    dodge=False,
    palette={"Codex higher": "#C58A19", "Claude higher": "#247BA0", "Equal": "#A0A0A0"},
    ax=diff_axis,
    edgecolor="white",
    linewidth=0.8,
)
diff_axis.axvline(0, color="#333333", linewidth=1)
diff_axis.set_title("Codex − Claude: sorted difference view", weight="bold", pad=16)
diff_axis.set_xlim(-3.25, 3.25)
diff_axis.set_xlabel("Signed ordinal difference (Codex minus Claude)")
diff_axis.set_ylabel("")
diff_axis.set_xticks(range(-3, 4))
diff_axis.grid(axis="x", alpha=0.25)
diff_axis.grid(axis="y", visible=False)
diff_axis.get_legend().remove()
for container in diff_axis.containers:
    diff_axis.bar_label(container, fmt="%+.0f", padding=4, fontsize=10)
diff_fig.text(
    0.5,
    0.01,
    "Positive values mean Codex scored higher; negative values mean Claude scored higher.",
    ha="center",
    fontsize=11,
    color="#555555",
)
diff_fig.tight_layout(rect=(0, 0.03, 1, 1))
diff_fig.savefig(DIFF_OUTPUT, dpi=220, bbox_inches="tight")
print(f"wrote {DIFF_OUTPUT}")
