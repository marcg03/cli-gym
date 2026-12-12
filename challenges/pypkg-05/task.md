`nix-build` fails in `test_download`, which needs the internet. Builds have
no network. Skip that test, and only that one, in `default.nix`.

