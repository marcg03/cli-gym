# Meson

## what
How is Meson used?
---
`meson setup build` configures into a build folder (always Ninja), then
`meson compile -C build` (or `ninja -C build`), `meson test -C build`,
`meson install -C build`. The build is described in `meson.build`, in a
small non-Turing-complete language; options in `meson.options`
(`meson_options.txt` before 1.1).

## dependency (medium)
How does Meson find a library?
---
`dependency('zlib')` tries pkg-config, then CMake config files, then
built-in detection; `required: false` makes it optional,
`version: '>=1.2'` checks the version. If it's missing and a wrap file
exists in `subprojects/`, Meson can build it as a subproject
(`--wrap-mode=forcefallback`).

## builtin-options (medium)
Which built-in options does every Meson project have?
---
`prefix`, `bindir`, `libdir`..., `buildtype` (debug, debugoptimized,
release...), `optimization`, `debug`, `default_library`
(shared/static/both), `b_sanitize`, `b_lto`, `werror`, `warning_level`.
Set with `-Dname=value` at setup or `meson configure`.

## destdir
How do you stage a Meson install?
---
`meson install -C build --destdir /stage` (or the `DESTDIR` environment
variable), like `make install DESTDIR=`.
