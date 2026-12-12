`proj/app.drv` is a GC root on app's build recipe, but a garbage collection
would still delete `compiler` from `pkgs.nix`, which app needs to build again.
Change your user's Nix settings so GC keeps it.

