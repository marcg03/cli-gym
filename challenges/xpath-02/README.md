# Answer: Make a relative symbolic link

```sh
ln -s ../releases/v2 links/current      # or: ln -sr releases/v2 links/current
```

- A symlink's target is read relative to the folder the *link* is in, not to
  where you ran `ln`: `ln -s releases/v2 links/current` points to
  `links/releases/v2`, which doesn't exist. `ln -r` (`--relative`) computes the
  right path for you.
- `cp` and `mv` take paths relative to the current folder, so the habit
  carries over wrongly.

**Remember:** A symlink target is relative to the link's folder; `ln -sr` works it out.
