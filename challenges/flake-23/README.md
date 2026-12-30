# Answer: A group of packages the check rejects

```nix
packages.${system}.hello = drv "hello-2.1";
legacyPackages.${system}.games = {
  chess = drv "chess-1.4";
  go = drv "go-0.9";
};
```

- Every entry directly under `packages.<system>` must be a derivation, and
  `games` is a plain set of them. `legacyPackages.<system>` may nest.
- Only the checking commands enforce this: `nix flake check` fails,
  `nix flake show` warns and leaves `games` out, `nix build` just follows the
  dots.
- `./site#games.chess` keeps working because the CLI tries
  `legacyPackages.<system>` after `packages.<system>`.
- "Legacy" means the nested layout from before flakes, not old packages.

**Remember:** `packages` is flat, `legacyPackages` can nest.
