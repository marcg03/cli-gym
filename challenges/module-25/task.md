`nix-instantiate --eval --strict eval.nix` fails with infinite recursion
since `host.nix` imports `monitoring.nix` only when `monitoring.enable` is on.
Fix host.nix so the exporter still runs only when monitoring is on.

