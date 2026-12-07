# Answer: List installed locales

```sh
locale -a > out.txt
```

- `-a` lists the locales you can set `LANG` to. `C.UTF-8` is built into glibc;
  others come from generated locale data (NixOS: `i18n.supportedLocales`).
- Setting a locale that isn't installed falls back to `C`, often with a
  `setlocale: cannot change locale` warning from bash or perl.

**Remember:** `locale -a` lists installed locales.
