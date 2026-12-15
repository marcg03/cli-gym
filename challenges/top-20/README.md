# Answer: Sort top by memory and keep it

Type `M`, `W`, `q`: 3 keys.

- `M` sorts by %MEM, `P` by %CPU (the default), `T` by TIME+, `N` by PID.
  Every sort is high to low; `R` reverses it. `<` and `>` move the sort to
  the next column left or right.
- `W` writes the current settings to `~/.config/procps/toprc`; top reads it
  at start, batch mode too.

**Remember:** `M` memory, `P` CPU, `W` save.
