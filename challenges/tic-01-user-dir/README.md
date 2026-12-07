# Answer: Compile a terminfo entry for yourself

```sh
tic -x -o ~/.terminfo foot.ti
```

- `tic` compiles terminfo source into the binary database; `-o DIR` names the
  folder. Entries go in a subfolder per first letter: `~/.terminfo/f/foot`.
- ncurses always looks in `~/.terminfo`, so no root is needed. Without `-o`,
  tic writes to the system folder if it can, else to `~/.terminfo`.
- Over ssh in one go: `infocmp -x foot | ssh host -- tic -x -`.

**Remember:** `tic -x -o ~/.terminfo file.ti`.
