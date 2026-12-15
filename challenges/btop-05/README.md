# Answer: Show process memory as a share in btop

Type `%`, `q`: 2 keys.

- `%` toggles the memory column between bytes (`MemB`) and percent
  (`Mem%`). Both are the resident set (RSS), read from `/proc/PID/stat`:
  btop's MemB is top's RES and ps's RSS.

**Remember:** `%` memory bytes or percent.
