`nix-instantiate --eval --strict eval.nix` fails with infinite recursion. Fix
`nebula.nix`: the lighthouse opens UDP port 4242, other hosts don't.
