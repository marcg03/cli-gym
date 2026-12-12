The debug build in `default.nix` (`-O0 -Werror`) fails with
`_FORTIFY_SOURCE requires compiling with optimization`. Make it build while
keeping `-O0`.

