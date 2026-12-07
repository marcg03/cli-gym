# ruff

## what
What does ruff replace?
---
Linters flake8 (and many plugins), isort, pyupgrade, pydocstyle (`ruff
check`), and the formatter black (`ruff format`), in one fast tool
configured in `[tool.ruff]`.

## rules (medium)
How are ruff's rules named, and which are on by default?
---
A prefix per source plus a number: `F401` (pyflakes, unused import),
`E501` (pycodestyle, line too long), `I001` (isort), `B` (bugbear), `UP`
(pyupgrade), `S` (bandit). Default: `E4`, `E7`, `E9`, `F`. Select with a
prefix (`select = ["E", "F", "I"]`).

## fix-safety (medium)
Safe vs unsafe fixes?
---
Safe fixes keep the code's meaning and run with `--fix`; unsafe ones
might change it (removing an unused variable whose value has side
effects) and need `--unsafe-fixes`. `--diff` previews either.

## noqa
How do you silence one ruff finding?
---
`# noqa: F401` on that line (always name the code). For files,
`per-file-ignores = { "tests/*" = ["S101"] }`; `ruff check
--add-noqa` adds them to existing code when adopting a rule.
