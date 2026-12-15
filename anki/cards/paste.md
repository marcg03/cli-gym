# paste

## columns
What does `paste a b` do?
---
Joins line 1 of a with line 1 of b, line 2 with line 2..., separated by a tab.
A shorter file gives empty fields.

## serial
What does `paste -s` do?
---
Joins all lines of each file into one line: `paste -sd+ nums | bc` adds up a
column. Each file gives one output line.

## stdin-dashes (medium)
What does `paste - - -` do?
---
Each `-` reads the next line of stdin in turn, so a single list becomes three
columns: `ls | paste - - -`.

## delim-list (medium)
How does `-d` work with more than one character?
---
`-d` takes a list and uses it in turn, cycling: `paste -sd ',;'` gives
`1,2;3,4`. `-d '\n'` is a newline, `-d '\0'` means no separator.
