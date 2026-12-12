# Answer: Change a Meson option

```sh
meson configure build -Dloud=true
meson compile -C build
```

- `meson configure build` alone lists every option and its value; with
  `-D` it changes them (or `meson setup --reconfigure build -Dloud=true`).
  Built-in ones: `-Dbuildtype=debug`, `-Dprefix=...`, `-Db_sanitize=address`.

**Remember:** `meson configure BUILD -Dopt=value`.
