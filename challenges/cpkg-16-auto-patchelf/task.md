`src/tool` is a prebuilt Linux binary. Packaged as is, `result/bin/tool` fails
with `No such file or directory`, though the file is there. Fix
`default.nix` so it runs.

