# Inputs: Van electrical system

## 1 Frame
- need: run the air conditioner non-stop while parked, off solar and batteries
- inside: battery, solar panel, charge controller, wiring, fuses and breakers, monitor, the occupant's operating tasks (reading state of charge, switching modes)
- outside / givens: the sun, ambient temperature, the 12 V DC air conditioner's internal design, the occupant's comfort needs
- actors: sun | solar energy in | in; occupant | mode commands and state-of-charge reading | both; air conditioner | 12 V DC power | out

## 2 Requirements
See requirements.md (R-001 to R-008). Numbers marked GUESS there: 11.0 V terminal minimum, 3% drop, 10% cutoff, ±5% accuracy, 800 Wh per day.

## 3 Functions and modes
- functions: not yet written (Step 3)
- modes: off, ECO cool, high cool, heat
- main behavior: not yet written

## 4 Structure and interfaces
- parts: battery | 12 V lithium, 200 Ah (about 2,560 Wh) | GIVEN; solar panel | 200 W | GIVEN; charge controller | crimped connectors | type not yet chosen
- interfaces: battery.dcOut -> controller.batteryIn | 12 V DC power | limit TBD | screw terminals to crimped lugs

## 5 Analysis
Not yet done (Step 5). Open: heating-mode electrical draw is unknown.

## 6 Trace
Not yet generated.

## 7 Problem found
Not yet found. Expected: high-cooling at 750 W exhausts the battery in about 3 h.
