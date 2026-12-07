# mypy and type checking

## gradual
What does "gradual typing" mean for mypy?
---
Unannotated code is treated as `Any` and not checked (unless
`--check-untyped-defs`), so annotations can be added a module at a time.
`Any` turns checking off for that value; `--strict` forbids most of it.

## py-typed (medium)
How does mypy get the types of an installed library?
---
From the library itself if it ships a `py.typed` marker (PEP 561), else
from a stub package (`types-requests`, `.pyi` files), else it reports
missing stubs. typeshed provides the stdlib's and many stub packages.

## ignore (medium)
How do you silence a single mypy error?
---
`# type: ignore[arg-type]` on the line (name the error code;
`--warn-unused-ignores` finds stale ones). `typing.cast(T, x)` asserts a
type; `reveal_type(x)` asks mypy what it inferred.

## pyright
mypy vs pyright?
---
Both check PEP 484 types; pyright (and basedpyright, used by Pylance)
is faster and infers more of unannotated code, mypy is the reference
implementation with plugins (Django, pydantic). Same annotations work in
both.
