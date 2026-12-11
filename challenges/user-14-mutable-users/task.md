`carol` was added with `useradd -m carol`. After the next activation (run
`/run/current-system/activate`, as a rebuild does) she was gone, while
`/home/carol` stayed, now owned by a bare number. Save to `out.txt` the NixOS
setting that made activation remove her, as `option = value`.
