# Answer: Make a module pass strict type checking

```python
def mean(xs: list[float]) -> float: ...
def counts(words: list[str]) -> dict[str, int]: ...
def first(xs: list[str]) -> str | None: ...
```

- Built-in generics (`list[str]`, `dict[str, int]`) since 3.9, `X | None`
  since 3.10; `collections.abc.Iterable`/`Sequence` accept more callers.
  Locals are inferred; an empty literal may need one
  (`c: dict[str, int] = {}`).

**Remember:** annotate arguments and return; `X | None` for optional.
