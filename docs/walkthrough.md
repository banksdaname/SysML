# SysML v2 Walkthrough (repeatable)

Use this for any new system. You answer questions in `inputs.md` (blank copy: `docs/inputs-template.md`). The `.sysml` files and the other deliverables are derived from those answers. Van examples are from `models/01-van-power`.

## How the pieces fit
```
inputs.md  ->  model/*.sysml  ->  requirements.md, trace-matrix.csv  ->  diagrams/  ->  README.md
(answers)      (the model)        (derived tables)                      (exports)      (story)
```
Rule: change an answer in `inputs.md` first, then update only what sits to the right of it.

## How answers become SysML
- A kind of thing (battery) becomes `part def`. One in this system becomes `part`.
- A number with a unit becomes an `attribute`.
- A connection point (terminal, plug) becomes a `port`, and what crosses it becomes a `port def`.
- A cable or link between two ports becomes a `connect`.
- A shall statement becomes a `requirement def` with a `satisfy` link to the part that meets it.
- A function becomes an `action def`. A mode becomes a `state`.

## Step 1: Frame
Questions:
1. What does the stakeholder need, in one sentence with no solution in it?
2. What do I control and answer for (inside)? What can I only accommodate (outside, a given)?
3. Who or what touches the boundary, and what crosses?
4. Where is the boundary fuzzy, and which way did I decide?

Output: one paragraph at the top of README.md, plus the `Frame` block in inputs.md.
Van example: need is AC while parked off solar and batteries; inside is the power system and the occupant's tasks; outside is the sun, the weather and the AC's internals. Each actor became an interface later.
Control test: can I choose or change it, and will I be accountable for how it performs? Givens become constraints. Designed things become parts. Actors become interfaces.

## Step 2: Requirements
Questions:
1. What does the need imply, one capability or constraint at a time?
2. What is the number and unit for each?
3. Is each number GIVEN, CHOSEN or GUESS?
4. How would I verify it (inspection, analysis, demonstration, test)?
5. Which requirements can one test cover together?

Output: 6 to 10 lines in inputs.md, then `requirements.md` with IDs R-001 and up.
Van example: R-004 merged voltage drop and terminal voltage into one 62 A load test.

## Step 3: Functions and behavior
Questions:
1. What does the system do, as verbs, with no part names?
2. Which requirement does each function satisfy?
3. What are the modes, and what moves it between them?
4. What is the one main behavior to draw (activity or state machine)?

Output: function and mode lines in inputs.md, then `action def` and `state def` in `model/`.
Van example: modes are off, ECO cool, high cool, heat. Functions are generate, store, convert, distribute, protect, monitor.

## Step 4: Structure and interfaces
Questions:
1. Which parts do I need to perform the functions?
2. What are each part's key numbers with units?
3. Where does each part connect, and what physical form is it (terminal, crimp, cable)?
4. What crosses each connection, and what are the limits?

Output: part and interface lines in inputs.md, then `part def`, `port`, `connect` in `model/`.
Van example: battery screw terminals to controller crimped lugs, carrying 12 V DC.

## Step 5: One analysis
Questions:
1. Which requirement is at risk, and what number would show it?
2. What are the inputs, and which are GIVEN, CHOSEN or GUESS?
3. What is the formula?
4. Does the result pass or fail against the requirement?

Output: the `Analysis` block in inputs.md, then the attributes and a calculation in `model/`.
Van example: energy budget. Battery about 2,560 Wh against 6 h at the AC's ECO draw.

## Step 6: Trace
Questions:
1. Does every requirement have a function, a part and a verification method?
2. Does every part trace to at least one requirement?

Output: `trace-matrix.csv` (requirement_id, function, part, verification_method, status), generated from steps 2 to 4. Do not type new facts into it.

## Step 7: Find one problem
Questions:
1. Where did two numbers or two requirements conflict?
2. Which view of the model showed it?
3. What did I change?

Output: `what-the-model-caught.md`. Van example: a 750 W high-cooling load drains the battery in about 3 h.

## Step 8: Export and explain
Questions:
1. Which two or three diagrams tell the story?
2. What tool and SysML version opened the model, and how can a reader open it?

Output: PNG or SVG in `diagrams/`, embedded in README.md.

## Step 9: Commit and tag
Questions:
1. Is each commit one idea?
2. Is the model finished enough for v1.0?

Output: small commits, then tag `v1.0`, add to the top-level README, and tick the Notion tracker.

## Updating the project when an answer changes
1. Edit the line in `inputs.md` and mark GIVEN, CHOSEN or GUESS.
2. Find what depends on it:
   - A requirement number changes: `requirements.md`, the analysis result, `trace-matrix.csv` status.
   - A part's value changes: its `attribute` in `model/`, the analysis, any requirement that quotes it.
   - A part is added or removed: `model/`, the interface lines, `trace-matrix.csv` (every part needs a requirement), the diagrams.
   - A boundary decision changes: re-run Steps 2 to 6.
3. Re-export any diagram that changed.
4. Commit with a message that names the answer that changed, for example `Heating draw measured 410 W (was GUESS 750 W): update R-002, analysis`.

## SysML syntax from van-test.sysml
The file today:
```
package VanPowerTest {
    part def Battery;
    part def SolarPanel;
    part def Van {
        part battery : Battery;
        part panel : SolarPanel;
    }
}
```
- `part def Battery;` is the kind of thing. `part battery : Battery;` is the van's one battery.
- This file has no ports yet. To model the battery's screw terminals and the controller's crimped lugs, extend it like this (draft syntax, not yet checked in Syside):
```
port def DcPower;
part def Battery { port dcOut : DcPower; }
part def ChargeController { port batteryIn : DcPower; }
part def Van {
    part battery : Battery;
    part controller : ChargeController;
    connect battery.dcOut to controller.batteryIn;
}
```
- `dcOut` is the screw-terminal pair. `batteryIn` is the crimped lugs. The `connect` line is the cable. `DcPower` is where voltage and current limits belong.
