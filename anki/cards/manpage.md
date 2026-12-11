# Writing man pages

## roff
What is a man page's source written in?
---
roff (troff/nroff), a typesetting language from the 1970s: text lines, plus
lines starting with `.` that are requests or macros. groff and mandoc format
it; the man macros (`-man`) or mdoc macros (`-mdoc`) give it structure.

## file-name
What is the name and place of the man page for `greet` in section 1?
---
`greet.1`, usually gzipped (`greet.1.gz`), in `man1/` under a man folder such
as `/usr/share/man` or `~/.local/share/man`.

## th
What does `.TH` set?
---
The title line: `.TH NAME SECTION [DATE [SOURCE [MANUAL]]]`, such as
`.TH GREET 1 2026-01-10 "greet 1.2" "User Commands"`.

## sh-ss
What do `.SH` and `.SS` do?
---
`.SH NAME` starts a section (NAME, SYNOPSIS...), `.SS` a subsection.

## name-line (medium)
How must the NAME section be written so that whatis and apropos index it?
---
One line `name \- description` (several names separated by commas). mandb
reads it.

## fonts
Which macros set bold and italic in a man page?
---
`.B text` bold, `.I text` italic, `.BR`, `.IR`, `.RB`... alternate two fonts
word by word. Inline: `\fB` bold, `\fI` italic, `\fR` back to normal.

## paragraphs (medium)
What do `.PP`, `.TP` and `.IP` do?
---
`.PP` a new paragraph. `.TP` a tagged paragraph: the next line is the tag
(such as an option), the rest indented under it. `.IP [tag]` an indented
paragraph with an optional tag on the same line.

## examples (medium)
How do you show a block of code in a man page, as typed?
---
`.EX` ... `.EE` (example, no filling), or `.nf` ... `.fi` (no fill), often
inside `.RS` ... `.RE` (indent).

## minus (medium)
Why write `\-` for an option dash in roff?
---
A plain `-` may be printed as a hyphen (U+2010), which can't be copied into a
shell. `\-` is the minus sign: `\-l`, `\-\-loud`.

## leading-period (medium, react)
A line of text that starts with `.` vanishes from the formatted page. Fix?
---
roff takes it as an (unknown) request. Start the line with `\&`, a
zero-width character: `\&.bashrc is read first.` Same for a leading `'`.

## mdoc (medium)
What is mdoc, compared with the man macros?
---
The BSD macro set: semantic (`.Nm` name, `.Nd` description, `.Fl` flag, `.Ar`
argument, `.Op` optional, `.Xr` reference) instead of fonts. A page starts
with `.Dd` (mdoc) or `.TH` (man). groff and mandoc read both.

## groff-mandoc (medium)
What are groff and mandoc?
---
Two roff formatters. groff (GNU) is the full typesetter man-db uses. mandoc
(BSD) reads only man and mdoc, faster and stricter, with `-T lint` to check a
page.

## view-raw (medium)
How do you format a man page file without man?
---
`groff -man -Tutf8 FILE | less -R`, or `mandoc FILE | less`.

## generators (medium)
Name ways to write a man page without writing roff.
---
scdoc (`scdoc < x.1.scd > x.1`), pandoc (`pandoc -s -t man x.md -o x.1`),
help2man (from `--help` and `--version`), ronn, asciidoctor (`-b manpage`),
Sphinx (`-b man`), clap_mangen for Rust programs.

## help2man (medium)
What does help2man do, and why are GNU tools' man pages short?
---
It runs a program with `--help` and `--version` and turns the output into a
man page. GNU tools generate theirs this way; the full documentation is the
info manual.

## pandoc-standalone (medium, react)
`pandoc -t man x.md -o x.1` gives a page with no title line. Why?
---
Without `-s` (`--standalone`) pandoc writes only the body, no `.TH`. Use
`pandoc -s -t man`.

## install (medium)
Where do you install a man page for yourself only, so man finds it?
---
`~/.local/share/man/man1/`, picked up when `~/.local/bin` is on `PATH`, or any
folder added to `MANPATH` (with a trailing `:`). Then `mandb` for apropos.
