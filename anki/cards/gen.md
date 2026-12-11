# Nix generations

## age-days (medium, react)
`nix-collect-garbage --delete-older-than 2w` fails. Why, and what works?
---
Nix takes ages in days only: `14d`. The same holds for `nix-env
--delete-generations` and `nix.gc.options` (the nix-gc service then fails).

## keep-last (medium)
How do you delete all but the last N generations of a profile?
---
`nix-env -p PROFILE --delete-generations +N`.
