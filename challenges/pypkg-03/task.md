`wc2` (already packaged in `default.nix`) imports the library in `textstats`,
which nixpkgs doesn't have. Write `textstats.nix` in the style of nixpkgs (a
function of its dependencies, built with the builder for libraries), so that
`default.nix` builds.

