`eval.nix` applies the overlays `banner.nix`, then `greeting.nix`. The banner
should show the greeting that greeting.nix sets ("hi there"), but it shows
"hello". Fix banner.nix, without changing the order.

