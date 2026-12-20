# Patterns across tools

## glob-vs-regex
`*` and `.` in a glob vs a regex?
---
Glob (shell, `find -name`, `case`, `.gitignore`, `fd -g`, `rg -g`): `*` is any
run of characters, `?` one character, `.` a plain dot.
Regex (grep, sed, awk, rg, fd): `.` is any character, `*` repeats what comes
before it, so "any text" is `.*`.

## flavors
Which regex flavor does each tool use by default?
---
| Flavor | Tools |
|---|---|
| BRE | `grep`, `sed`, `expr`, vim (its own magic rules) |
| ERE | `grep -E`, `sed -E`, awk, `[[ =~ ]]`, `find -regextype posix-extended` |
| Perl-like | `grep -P`, `rg` (Rust regex), Python `re`, `jq test()` (Oniguruma) |
| emacs-like | `find -regex` by default |

## bre-ere
BRE vs ERE: what differs?
---
In ERE, `+ ? | ( ) { }` are operators. In BRE they're plain characters, and
GNU BRE spells the operators `\+ \? \| \( \) \{ \}`. `*`, `.`, `[ ]`, `^`, `$`
are the same in both.

## perl-only (medium)
What works only in Perl-style regexes (`grep -P`, rg, Python)?
---
`\d \w \s` shortcuts (GNU grep and sed know `\w \s`, not `\d`), lazy `*?`,
lookarounds `(?=...)` (not in rg without `-P`), non-capturing `(?:...)`, and
`\b` across all of them. `[[:digit:]]` and `[0-9]` work everywhere.

## whole-or-part (medium)
Whole string or anywhere?
---
Anywhere: grep, sed, awk, rg, fd, `[[ =~ ]]`, `jq test()`. Whole: `find -name`
(base name), `find -path` and `-regex` (whole path), `case`, `[[ == ]]`,
`.gitignore` lines, `fd -g`. `grep -x` makes grep match whole lines.

## gitignore
How does a `.gitignore` glob differ from a shell glob?
---
Without a `/`, it matches at any depth (`*.log`). A leading `/` anchors it to
that folder; a trailing `/` matches only folders; `**` crosses folders; `!`
re-includes. rg, fd and `git ls-files` follow these rules; `rg -g` and `fd
-E` use the same syntax.

## find-path (medium)
`find -name` vs `-path`: what does `*` match?
---
`-name` sees only the base name, so `*` can't hold a `/`. `-path` matches the
whole path as find prints it (`./a/b/c.txt`), and there `*` crosses `/`:
`-path '*/gen/*'`. `-regex` is the same idea with a regex.

## quoting (react)
`find . -name *.txt` works in one folder and fails in another. Why?
---
Unquoted, the shell expands `*.txt` first when the current folder has `.txt`
files, so find gets their names instead of the pattern. Quote patterns meant
for the tool: `'*.txt'`.

## bash-regex (hard, react)
`[[ $s =~ "^a.*z$" ]]` never matches. Why?
---
Quoted parts of a `[[ =~ ]]` regex are matched literally. Leave it unquoted, or
put it in a variable: `re='^a.*z$'; [[ $s =~ $re ]]`.

## case-insensitive (medium)
Ignore case in each tool?
---
`grep -i`, `rg -i` (and `-S` smart case), `fd -i` (smart case by default),
`find -iname`, `sed 's/a/b/I'`, awk `tolower($0) ~ /re/` or `IGNORECASE=1`
(gawk), `shopt -s nocasematch` for `[[ ]]` and `case`, `less -i`, vim `\c`.

## posix-classes (hard, react)
Where does `[[:alpha:]]` work, and what does it match?
---
- grep, sed, gawk, bash globs and `[[ ]]`, `case`, `find -name`, jq: the
  locale's letters (`é` too in UTF-8).
- rg: ASCII letters only; `\w` and `\p{L}` are Unicode there.
- tr: written `[:alpha:]`, ASCII bytes only.
- Python `re`: not supported. `[[:alpha:]]` is the set `[:alph` followed by
  `]`, with a FutureWarning "Possible nested set".
