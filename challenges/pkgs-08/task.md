`answer.nix` overrides the version of the package in `tool.nix` to 2.0, but
its `url` still downloads version 1.0. Change tool.nix so that a changed
version reaches the url.

