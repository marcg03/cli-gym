# ripgrep

## glob-anchor (medium)
`rg -g`: which files do `*.c`, `src/*.c`, `src/**/*.c` and `/*.c` match?
---
- `*.c`: no slash, so any depth.
- `src/*.c`: only files directly in `src`. `*` doesn't cross a `/`.
- `src/**/*.c`: every level below `src`, and `src` itself.
- `/*.c`: only the current folder.

A slash at the start or in the middle ties the glob to the folder you are in.

## include-vs-exclude (medium, react)
`rg -g '!docs' X` skips the `docs` folder. Why does `rg -g docs X` find nothing?
---
An exclusion can stop at the folder: rg never enters it. An include has to match
each file, and `docs/a.md` is not named `docs`. Write `-g 'docs/**'`, or
`-g '**/docs/**'` for any depth.

## path-or-glob (medium)
Limit rg to one folder: path argument or `-g`?
---
The path argument: `rg X src`. The kernel opens it, so `./src`, `../src` and
absolute paths all work. Use `-g` for what a path can't say: names (`*.h`),
folders at any depth (`**/tests/**`), and exclusions (`!vendor`).

## regex-specials (medium)
Which characters need a backslash in an rg pattern to mean themselves?
---
`\ . + * ? ( ) | [ { ^ $`. The rest are plain: `#`, `"`, `/`, `<`, `>`, `=`, `-`, `,`
and `;` need nothing (but a pattern starting with `-` needs `-e`). To escape
nothing at all, use `-F`.

## quote-or-escape (medium, react)
`rg "\$HOME"` finds nothing in a file that contains `$HOME`. Why?
---
Two programs read the pattern. Inside double quotes the shell turns `\$` into `$`,
so rg gets `$HOME`, where `$` means end of line. With single quotes the shell
changes nothing: `rg '\$HOME'` works, and so does `rg -F '$HOME'`.
