# Palette

Read when coloring a chart or diagram. These colors work on both light and dark backgrounds and were checked for color-blind separation with a palette validator (adjacent pairs, both modes). Use them in this order; never cycle or invent a ninth.

## Series colors (in order)
| Slot | Hue | Light background | Dark background |
|---|---|---|---|
| 1 | Blue | `#257de0` | `#338ced` |
| 2 | Orange | `#f47230` | `#e76624` |
| 3 | Aqua | `#00b894` | `#00a888` |
| 4 | Yellow | `#f2a600` | `#d28e05` |
| 5 | Magenta | `#ee7fac` | `#e24d8b` |
| 6 | Violet | `#6a4ce2` | `#9887ef` |

- More than 6 series: keep the top 5 and fold the rest into "Other" (grey).
- Scatter plots and overlapping marks: 3 series at most, since only the first 3 stay apart when every pair can touch.
- Light-mode orange, aqua, yellow and magenta are low contrast on white: label those marks directly or show the values.
- One series: slot 1 only. Highlight one item: slot 1 for it, grey for the rest.

## Status colors (only for status, always with a label or icon)
| Status | Color | Text on it |
|---|---|---|
| Good | `#0aac23` | white |
| Warning | `#fbb315` | black |
| Serious | `#f18a59` | white |
| Critical | `#dc3c3d` | white |

## Neutrals
| Use | Light | Dark |
|---|---|---|
| Background | `#ffffff` | `#191919` |
| Main text | `#191919` | `#efefef` |
| Labels, axes, source line | `#666666` | `#9c9c9c` |
| Gridlines | `#e7e7e7` | `#303030` |
| "Other" and context | `#9c9c9c` | `#6b6b6b` |

## Which mode
- A file that lives somewhere fixed (Excel, Word, PNG): build for its background, usually light.
- Markdown and chat that switch with the viewer's theme: let the viewer's Mermaid theme choose colors; only add the status colors above, which read on both.
- Font: the system sans (Segoe UI on Windows). No 3D, shadows, gradients or decorative icons.
