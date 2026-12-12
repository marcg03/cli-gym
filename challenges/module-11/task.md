`nix-instantiate --eval --strict eval.nix` fails because `revision.nix` asks for
`self`. Change only `eval.nix` so every module can take `self` as an argument.
