# Answer: Swap the library a binary asks for

```sh
patchelf --replace-needed libimg.so.1 libimg.so.2 viewer
```

- `DT_NEEDED` entries in the dynamic section are just names the loader
  searches for; `--replace-needed` rewrites one, `--add-needed` and
  `--remove-needed` add or drop them, `--print-needed` lists them.
- Only safe when the new library really keeps the same ABI: same functions,
  same struct layouts. A major version bump (`.so.1` to `.so.2`) usually means
  it doesn't; here it does by construction.
- The real fix is a rebuild; patching is for binaries you can't rebuild.

**Remember:** `patchelf --replace-needed OLD NEW file`.
