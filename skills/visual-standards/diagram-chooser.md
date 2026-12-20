# Diagram chooser

Read when the visual shows ideas, steps, causes, plans or relationships rather than numbers. The 12 types follow Venngage's "12 Types of Diagrams and How to Choose the Right One". Fit is for Desktop Support and ITSM work.

| Diagram | Use when | Example | Fit | Mermaid |
|---|---|---|---|---|
| Flowchart, decision tree, feedback loop | A process branches, decides or loops | Ticket routing; "reimage or repair?" | ✅ Often | `flowchart` |
| Matrix or quadrant | Items placed on two axes | Fixes by impact and effort, quick wins top left | ✅ Often | `quadrantChart` |
| Fishbone | Listing possible causes of one outcome | Causes of failed deployments | ✅ Then test with `competing-hypotheses` | `ishikawa` ⚠ |
| Roadmap or Gantt | Work over time, with dependencies | Windows upgrade waves | ✅ Often | `gantt`, `timeline` |
| Venn | Overlap between 2 or 3 groups | Devices that are end-of-life *and* unpatched | ⚠ Only with a real count in every region | `venn` ⚠ |
| Funnel or journey map | Stages with drop-off, or a user's path | Request to fulfilled, and where tickets stall | ⚠ Only with stage counts | `journey`; funnel as a sorted bar |
| Tree | Ranked categories, parent to child | Request type hierarchy | ⚠ Sometimes | `flowchart TD` |
| Hierarchy or org chart | Reporting lines and roles | Support tiers and escalation owners | ⚠ Roles, not names | `flowchart TD` |
| Mind map | Brainstorming around one idea | Scoping a sweep | ⚠ Early thinking, not final reports | `mindmap` |
| SWOT | Strategy discussion | Keep an in-house tool or move to SaaS | ⚠ Rarely; easily filled with opinion | A 2x2 table |
| Circle diagram | Parts of a whole, or a cycle | The monthly patch cycle | 🛑 Rarely; a stacked bar or flowchart is clearer | `flowchart LR` loop |
| Pyramid | Building blocks ranked by importance | Support tier model | 🛑 Rarely; the shape implies sizes the data may not support | A ranked list |

⚠ `ishikawa` and `venn` are new Mermaid types and may not render in every viewer. If one shows as code, use a table: causes grouped under headings, or the region counts.

## Rules
- Each box holds a short label: a role, system or step, never a person's name.
- Arrows run one way (left to right, or top to bottom) and never cross if you can help it.
- 7 or fewer boxes per level; split a bigger diagram into two.
- The title states the point: "Tickets stall at approval", not "Request flow".
