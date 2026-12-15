# Answer: Lay out debug files so gdb finds them

```sh
for f in incoming/*; do
    id=$(readelf -n "$f" | sed -n 's/.*Build ID: //p')
    mkdir -p debug/.build-id/${id:0:2}
    mv "$f" debug/.build-id/${id:0:2}/${id:2}.debug
done
```

- gdb (userspace) looks up a separate debug file by the build ID of each
  loaded module: `<debug-file-directory>/.build-id/ab/cdef....debug`, where
  `ab` is the first byte of the ID in hex. The default directory is
  `/usr/lib/debug`; distro `-dbgsym`/`-debuginfo` packages install there.
- It also tries `.gnu_debuglink` (a file name plus CRC in the binary), next to
  the binary and in `<dir>/<binary's folder>`.
- On NixOS, packages built with `separateDebugInfo = true` put this tree in
  their `debug` output; `environment.enableDebugInfo = true` links them into
  `/run/current-system/sw/lib/debug` and points gdb there.
- `.build-id/ab/cdef...` without `.debug` is a symlink to the binary itself.

**Remember:** `<dir>/.build-id/<first 2 hex>/<rest>.debug`, found by build ID.
