nixpkgs' `pass` package function takes `waylandSupport` (false by default) and
`x11Support` (true). In `overlay.nix`, make `pass` built for Wayland only.
