# Handoff from claude.ai chat "MBSE tools and systems engineering" (2026-12-16)

Note: the chat had been compacted; only messages 11–32 of 32 were readable, so early setup is not captured.

## Goal
Learn SysML v2 / MBSE for interviews using a van power system model as the practice project.
Study plan: Notion page with 6 modules and a 9-step checklist
https://app.notion.com/p/438fa68774d88144b333fafdef00b4e6

## Decisions
- SysML v2 only; do not fall back to v1. A v1→v2 concept map was added so the v1 picture carries over
  (BDD/IBD→part def/part, ports/flows, constraint blocks→constraint defs, allocations,
  profiles→metadata, views/viewpoints, value types/units).
- Write models as text in VS Code (SysIDE) and keep `.sysml` files in Git. Use SysON (web) only to draw diagrams.
- SysON is not the source of truth: models live inside the tool, it supports only a subset of textual syntax,
  little version history, and its own export is a tool-specific JSON.
- Extensions: Syside Editor: SysML v2 Essential (free, text only) – install first;
  Syside Modeler: SysML v2 Professional (paid, adds diagrams) – unknown whether it conflicts;
  alternatives: SysML v2.0 Language Support (JamieD), Spec42.
- Trade-off: dropping v1 means less overlap with postings asking for Cameo/SysML v1.

## Done
- VS Code updated in the Chromebook Linux container (was 1.102.3).
- `van-test.sysml` created; six study visuals added to the Notion page (Modules 1, 4, 5 clip last caption line).

## Open
- Confirm `van-test.sysml` gets keyword highlighting and `part` autocomplete in VS Code.
- Upload `van-test.sysml` to SysON and confirm it draws the diagram (tests text-in-Git / diagrams-in-SysON).
- Not yet tried: Notion Markdown Sync and StudyPath plugins.
- Build the van model from the 9-step checklist in Notion (needs fetching the page).

## Layout
`models/01-van-power/` → README.md, requirements.md, model/, diagrams/, trace-matrix.csv, what-the-model-caught.md
