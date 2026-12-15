# Answer: Keep the output you are reading

In less, type `s`, then `report.txt` and Enter at the `log file:` prompt, then
`q`: 13 keys.

- `s FILE` saves the input to FILE, all of it, read to the end. It works only
  when less reads a pipe ("Input is not a pipe" on a file).
- `-o FILE` on the command line (`cmd | less -o out.txt`) does the same from
  the start; `-O` overwrites without asking.
- `| m cmd` pipes part of the input to a command (from mark m to the screen).

**Remember:** s saves piped input from inside less.
