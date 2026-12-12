`eval.nix` calls `.override { port = 8443; }` on the site in `answer.nix`,
which fails. Make answer.nix's site overridable, without editing `site.nix`.
Use nixpkgs' lib (`import <nixpkgs/lib>`).

