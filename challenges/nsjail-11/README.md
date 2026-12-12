# Answer: Write an nsjail config file

```sh
cat > /root/box.cfg <<'END'
mode: ONCE
hostname: "box"
envar: "PATH"
mount {
  src: "/"
  dst: "/"
  is_bind: true
}
END
```

- Config files are protobuf text (`config.proto` in nsjail's source): each
  option, and `mount { }` blocks (`rw: true` to write, `fstype: "tmpfs"`).
  Options after `-C FILE` on the command line override it.

**Remember:** `nsjail -C file.cfg`: protobuf text, `mount { }` blocks.
