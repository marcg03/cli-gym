# Answer: Handle names with spaces

```sh
find notes -name '*.md' -print0 | xargs -0 cat > out.txt
```

- xargs splits its input at spaces, so `notes/team meeting.md` becomes two names,
  `notes/team` and `meeting.md`, and cat fails.
- `-print0` ends each path with a null byte instead of a newline. No file name can
  hold one, and `xargs -0` splits at null bytes only.

**Remember:** `find -print0 | xargs -0` is safe with any name.
