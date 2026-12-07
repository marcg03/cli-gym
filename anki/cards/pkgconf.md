# pkg-config

## what
What problem does pkg-config solve?
---
Each library installs a `name.pc` file describing its compile flags
(`Cflags`) and link flags (`Libs`), so builds ask `pkg-config --cflags
--libs name` instead of hardcoding paths. pkgconf is the modern
implementation of the same tool.

## search-path (medium)
Where does pkg-config look for `.pc` files?
---
`PKG_CONFIG_PATH` first, then its built-in list (`pkg-config --variable
pc_path pkg-config`: `/usr/lib/pkgconfig`, `/usr/share/pkgconfig`...).
`PKG_CONFIG_LIBDIR` replaces the built-in list (cross builds),
`PKG_CONFIG_SYSROOT_DIR` prefixes the paths it prints.

## requires-private (medium)
`Requires` vs `Requires.private`, `Libs` vs `Libs.private`?
---
`Requires` names packages whose flags users always need too (their headers
include them). The `.private` fields are only needed to link statically and
are added by `pkg-config --static`; shared libraries already record their
own dependencies.

## exists
How does a build script test for a library with pkg-config?
---
`pkg-config --exists 'geo >= 2.0'` (exit code), `--atleast-version=2.0
geo`, `--modversion geo`; `--print-errors` explains a failure.
`--list-all` lists every package it can see.
