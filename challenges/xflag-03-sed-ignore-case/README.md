# Answer: Replace text in any letter case with sed

```sh
sed 's/foo/bar/gI' notes.txt > out.txt
```

- In sed, `-i` means *in place*, not ignore case: `sed -i 's/foo/bar/'` edits
  the file. Case-insensitive matching is the `I` flag on the command
  (`s/foo/bar/gI`, `/foo/Id`), a GNU extension.
- `-i` elsewhere: `grep -i`, `rg -i`, `fd -i`, `find -iname`, `less -i` ignore
  case; `rm -i`, `cp -i`, `mv -i` ask; `sed -i`, `perl -i` edit in place; `nix-shell -i` picks
  the interpreter.

**Remember:** sed's ignore-case is the `I` flag; `sed -i` edits in place.
