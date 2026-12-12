# Answer: Step the game of life

```glsl
float next = (n == 3.0 || (alive == 1.0 && n == 2.0)) ? 1.0 : 0.0;
```

- Conway's rule, B3/S23: a dead cell with exactly 3 neighbours is born; a
  live cell with 2 or 3 survives; every other cell is dead next step.
- Each fragment computes only its own cell from what it reads (gather): it
  can never write to a neighbour.

**Remember:** B3/S23: born on 3, survives on 2 or 3.
