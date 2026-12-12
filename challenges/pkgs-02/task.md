`base.nix` is a function from the finished set to the set (`self: { ... }`),
and `change.nix` is a change to it (`final: prev: { ... }`). Write `answer.nix`:
the finished set with the change applied, so that `url` follows the new port.
Use nixpkgs' lib (`import <nixpkgs/lib>`).

