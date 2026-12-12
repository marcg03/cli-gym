Make `colors.sh` print `truecolor` when the terminal announces 24-bit color
(`COLORTERM` is `truecolor` or `24bit`), else `256` when terminfo says it has
at least 256 colors, else `basic`.
