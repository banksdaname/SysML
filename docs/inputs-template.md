# Inputs: <model name>

Fill this in per model, top to bottom. It is the single place your answers live.
Everything else (`requirements.md`, `model/*.sysml`, `trace-matrix.csv`, README) is derived from it.
Mark each number as GIVEN (from a datasheet or the stakeholder), CHOSEN (my design decision) or GUESS (to check).

## 1 Frame
- need: <one sentence, no solution in it>
- inside (I design or operate it): <list>
- outside / givens (I only accommodate it): <list>
- actors: <name | what crosses the boundary | direction>

## 2 Requirements
One line each: `R-001 | shall statement | number + unit | method | GIVEN/CHOSEN/GUESS`

## 3 Functions and modes
- functions: `F-01 | verb phrase | satisfies R-... | performed by <part>`
- modes: <mode names> and what moves between them
- main behavior: <activity or state machine, one line>

## 4 Structure and interfaces
- parts: `name | kind of thing | key attributes with units | satisfies R-...`
- interfaces: `part.port -> part.port | what crosses | limits | physical form (terminal, cable)`

## 5 Analysis
- question: <what are we checking>
- inputs: `name = value unit | GIVEN/CHOSEN/GUESS`
- calculation: <formula>
- result: <number + unit> | pass/fail against R-...

## 6 Trace (generated from 2-4; do not type new facts here)

## 7 Problem found
- conflict or gap: <what>
- how the model exposed it: <where>
- change made: <what>
