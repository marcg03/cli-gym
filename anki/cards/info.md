# info

## what
What is info?
---
GNU's documentation system: manuals written in Texinfo, read as a tree of
nodes with menus and cross-references, in the `info` reader or Emacs.

## node
What is a node in an info manual?
---
One section of the manual, with links to the Next, Previous and Up nodes and
often a menu of nodes below it.

## dir
What does `info` with no argument show?
---
The dir node: a menu of every installed manual, from the `dir` file in each
info folder (filled by `install-info`).

## open-node
How do you open one node of a manual from the shell?
---
`info MANUAL 'NODE'`, such as `info coreutils 'sleep invocation'`. Many
commands have a dir entry, so `info sleep` gets there too.

## move-keys
In info, which keys follow the structure of the manual?
---
`n` next node, `p` previous, `u` up, `t` top, `l` back to the last node,
`d` the dir menu. Space and Backspace read on through all nodes.

## links
In info, how do you follow a menu item or a cross-reference?
---
`Tab` to the next link, `Enter` to follow it. `m NAME` picks a menu item by
name, `f NAME` a cross-reference (`*Note`).

## search-keys (medium)
In info, how do you search the index and the text?
---
`i TOPIC` jumps to the index entry, `,` to the next match. `s` (or `/`)
searches the text, `}` and `{` repeat it.

## apropos
How do you search the indexes of every installed manual?
---
`info -k WORD` (`--apropos`).

## output
How do you save an info node, or a whole manual, as text?
---
`info MANUAL NODE -o FILE` for one node (`-o -` to standard output);
`--subnodes` adds every node below it.

## infopath (medium)
Where does info look for manuals?
---
In `INFOPATH`, then its built-in folders and `../share/info` next to each
folder on `PATH`. A trailing `:` in INFOPATH keeps the defaults after yours.

## man-fallback (medium, react)
`info tool` shows a man page instead of a manual. Why?
---
info found no manual named `tool`, so it shows the man page of that name
without an error. `info -w tool` says what it found.

## texinfo (medium)
What builds info manuals, and from what?
---
`makeinfo` (texi2any) from Texinfo sources (`.texi`): `.info` files, HTML with
`--html`, PDF with `texi2pdf`. `install-info FILE.info DIR/dir` adds the
manual to the dir menu.

## info-vs-man
When is info worth opening instead of man?
---
For GNU tools (coreutils, bash, sed, grep, gawk, find, tar, make, gcc, gdb):
their man pages are summaries, the info manual is the full documentation,
with examples and explanations.
