# Requirements

Stakeholder need: run the air conditioner non-stop while parked, off solar and batteries.

Baseline (user-supplied): 12 V DC roof air conditioner (9000 BTU cooling about 2300 W thermal, 4500 BTU heating about 1000 W thermal, 750 W max electrical, 30–62 A rated, built-in low-voltage cutoff 10.5 V ±0.5 V; vendor claims 8–10 h ECO mode on a 200 Ah lithium battery, unverified), VEVOR 12 V 200 Ah LiFePO4 battery, 200 W solar panel.

| ID | Requirement | Verification method | Status |
|----|-------------|---------------------|--------|
| R-001 | The system shall power the air conditioner in ECO cooling mode continuously for at least 6 h (objective 8 h) without shore power. | Analysis, then Test (overnight run) | Draft |
| R-002 | The system shall power the air conditioner in heating mode continuously for at least 6 h without shore power. | Analysis, then Test | Draft |
| R-003 | The system shall power the air conditioner in high cooling mode (750 W) continuously for at least 3 h without shore power. | Analysis, then Test | Draft |
| R-004 | At the air conditioner's 62 A maximum rated current, the voltage drop from battery to air conditioner terminals shall be 3% or less (0.36 V at 12 V), and the terminal voltage shall be at least 11.0 V (top of the unit's 10.5 V ±0.5 V cutoff). | Test (one 62 A load test) | Draft |
| R-005 | The system shall protect each circuit against overload with a fuse or breaker rated at no more than 125% of the circuit's design current. | Inspection | Draft |
| R-006 | The system shall display battery state of charge to the driver, accurate to within ±5%. | Test | Draft |
| R-007 | The system shall disconnect loads at 10% battery state of charge, before the air conditioner's own 10.5 V cutoff trips. | Test | Draft |
| R-008 | The solar array shall deliver at least 800 Wh per day at 5 peak sun hours. | Analysis | Draft |

## Shared tests
- **Overnight run:** one test covers R-001 and R-006 (state of charge read against a reference meter throughout) and ends by reaching the R-007 cutoff.
- **62 A load test:** one test covers R-004, plus the R-005 check that the fuse holds at rated current.

Open item: the listing gives no electrical draw for heating mode (1000 W is thermal output, 750 W is the stated maximum). Get the heating-mode current from the manual or a meter; until then the heating analysis uses 750 W as a worst case.
