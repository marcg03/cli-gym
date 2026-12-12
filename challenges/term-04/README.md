# Answer: Ship a terminfo entry to a server

```sh
infocmp -x foot > foot.ti
tic -x -o server/.terminfo foot.ti
```

- On a real server it is one line: `infocmp -x foot | ssh host -- tic -x -`.
  As a normal user, tic writes to `~/.terminfo`, which ncurses searches first
  after `$TERMINFO`.
- Keep `-x` on both sides, or `RGB` and other extended capabilities are lost.

**Remember:** `infocmp -x TYPE | ssh host -- tic -x -`.
