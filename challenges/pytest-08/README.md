# Answer: One test, many inputs

```python
import pytest
from num import is_even

@pytest.mark.parametrize("n, want", [(0, True), (7, False), (10, True), (-3, False)])
def test_is_even(n, want):
    assert is_even(n) == want
```

- Each tuple becomes a test with an id like `test_is_even[7-False]`
  (`ids=` to name them, `pytest.param(..., marks=...)` per case).

**Remember:** `@pytest.mark.parametrize("a, b", [(...), ...])`.
