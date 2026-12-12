# Answer: Round money correctly

```python
from decimal import Decimal, ROUND_HALF_UP
Decimal('2.675').quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)   # 2.68
```

- `round(2.675, 2)` gives `2.67`: the float is really 2.67499999... and
  `round` also rounds halves to even (`round(2.5)` is 2). Use `Decimal` from
  strings for money.

**Remember:** floats can't hold 2.675; `Decimal` + `ROUND_HALF_UP`.
