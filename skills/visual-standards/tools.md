# Tools

Read when building a visual. Pick the tool by where the visual will be read. Colors come from `palette.md`.

| Where it's read | Tool | Notes |
|---|---|---|
| Excel workbook | Native chart with Python `openpyxl` (bar, column, line, scatter, pie) | No native histogram or box plot: chart pre-counted bins as columns |
| Word, email, slides | PNG from Python `matplotlib`, 200 dpi | Light background |
| Markdown, GitHub, chat | Mermaid code block | Leave colors to the viewer's theme so it reads in light and dark mode |
| Copilot chat | Mermaid, or a table | ⚠ Check once that it renders in your tenant |
| Nothing above works | A table | Never a misleading picture |

## matplotlib house style
```python
import matplotlib.pyplot as plt

SERIES = ["#257de0", "#f47230", "#00b894", "#f2a600", "#ee7fac", "#6a4ce2"]
plt.rcParams.update({
    "font.family": ["Segoe UI", "DejaVu Sans"], "font.size": 10,
    "axes.prop_cycle": plt.cycler(color=SERIES),
    "axes.spines.top": False, "axes.spines.right": False,
    "axes.edgecolor": "#c2c2c2", "axes.labelcolor": "#666666",
    "xtick.color": "#666666", "ytick.color": "#666666",
    "axes.grid": True, "axes.grid.axis": "y", "grid.color": "#e7e7e7", "axes.axisbelow": True,
    "axes.titlesize": 13, "axes.titleweight": "bold", "axes.titlelocation": "left",
})

fig, ax = plt.subplots(figsize=(8, 4.5))
months = ["Jun", "Jul", "Aug", "Sep", "Oct", "Nov"]
counts = [3, 2, 3, 2, 2, 4]  # Fake example data.
bars = ax.bar(months, counts, color=SERIES[0])
ax.bar_label(bars, color="#191919")  # Label values; then gridlines can go.
ax.grid(False)
ax.set_yticks([])
ax.spines["left"].set_visible(False)
ax.set_ylim(bottom=0)
ax.set_title("VPN tickets doubled in November")
fig.text(0.01, 0.01, "Source: fake example data, Jun to Nov 2026", color="#666666", fontsize=8)
fig.savefig("VPNTickets-<Shorthand>-Chart-20261220_170000.png", dpi=200, bbox_inches="tight")
```

## openpyxl native chart
```python
from openpyxl import Workbook
from openpyxl.chart import BarChart, Reference

wb = Workbook()
ws = wb.active
ws.title = "Charts"
rows = [("Jun", 3), ("Jul", 2), ("Aug", 3), ("Sep", 2), ("Oct", 2), ("Nov", 4)]  # Fake example data.
ws.append(("Month", "VPN tickets"))
for row in rows:
    ws.append(row)
chart = BarChart()
chart.title = "VPN tickets doubled in November"
chart.y_axis.scaling.min = 0
chart.legend = None
chart.add_data(Reference(ws, min_col=2, min_row=1, max_row=7), titles_from_data=True)
chart.set_categories(Reference(ws, min_col=1, min_row=2, max_row=7))
chart.series[0].graphicalProperties.solidFill = "257DE0"
ws.add_chart(chart, "D2")
ws["D18"] = "Source: fake example data, Jun to Nov 2026"
wb.save("VPNTickets-<Shorthand>-Report-20261220_170000.xlsx")
```

## Mermaid with status colors
````markdown
```mermaid
flowchart LR
    A[Request raised] --> B{Approval needed?}
    B -->|Yes| C[Manager approval]
    B -->|No| D[Fulfil]
    C --> D
    classDef critical fill:#dc3c3d,color:#fff,stroke:#dc3c3d
    class C critical
```
````
Here the red box flags the step where tickets stall; say so in the sentence under the diagram, too.

## Rules
- File names follow the log pattern: `<Subject>-<Project>-<Type>-yyyyMMdd_HHmmss.png`, such as `VPNTickets-<Shorthand>-Chart-20261220_170000.png`. PascalCase parts, hyphens between them, an underscore only between date and time.
- Charts and their Markdown table come from the same counts.
- ⚠ Open a PNG or workbook once before sharing; the model can't see the render.
