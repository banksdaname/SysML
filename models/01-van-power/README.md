# 01 – Van electrical system (SysML v2)

**Frame.** The stakeholder is a van owner who wants to run the air conditioner non-stop while parked, powered only by solar panels and batteries (no shore power). The system boundary is the van's 12 V/AC electrical system: solar array, charge controller, lithium and gel battery banks, inverter, fuse and breaker panel, and monitor, with the air conditioner as the main load. External to the system: the sun (energy source), the driver (reads state of charge, operates breakers), the air conditioner and other loads, and the ambient environment (temperature, shade).

## Contents
- `requirements.md` – requirements R-001 and up, each with a verification method (inspection, analysis, demonstration, test)
- `model/` – SysML v2 `.sysml` text files (source of truth)
- `diagrams/` – PNG/SVG exports from the Syside visualizer
- `trace-matrix.csv` – requirement → function → part → verification → status
- `what-the-model-caught.md` – a real conflict or gap the model exposed

## Tool
Syside Editor: SysML v2 Essential (Sensmetry) in VS Code on Chromebook Linux. SysML v2 text. Open the folder in VS Code and open any file in `model/`.
