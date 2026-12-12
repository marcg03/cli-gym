# Answer: Fix closures made in a loop

```python
handlers = [lambda w=w: print(w) for w in words]
```

- A closure looks up `w` when it runs, not when it's made, so they all see the
  last value. A default argument (`w=w`) captures it at creation;
  `functools.partial` works too.

**Remember:** closures bind late; capture with `w=w`.
