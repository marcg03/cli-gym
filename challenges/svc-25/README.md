# Answer: Find what depends on a unit

```sh
systemctl list-dependencies --reverse --plain db.service > out.txt
```

- Without `--reverse` it shows what UNIT pulls in. It follows Requires,
  Wants, BindsTo, PartOf... recursively for targets; `--all` recurses into
  everything.
- `--plain` swaps the tree glyphs for plain indentation. Before stopping a
  unit, `--reverse` tells you what goes down with it.

**Remember:** `systemctl list-dependencies --reverse UNIT`: the units that depend on UNIT.
