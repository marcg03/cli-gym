`cache` is a binary cache that holds `app` from `pkgs.nix`, signed with the key
in `cache.pub`. Get app into the store from that cache instead of building it,
without changing any nix.conf.

