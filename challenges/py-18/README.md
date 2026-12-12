# Answer: Run a command and use its output

```python
r = subprocess.run(['ls', '-1', 'data'], capture_output=True, text=True, check=True)
```

- A list of arguments runs without a shell: no quoting problems, no injection.
  `check=True` raises on failure, `text=True` gives `str` instead of bytes.

**Remember:** `subprocess.run([...], capture_output=True, text=True, check=True)`.
