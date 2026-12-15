# Answer: Leave folders out of an archive

```sh
tar -cf proj.tar --exclude=.git --exclude=build proj
tar -tf proj.tar > out.txt
```

- tar options like `--exclude` are positional: they apply to the paths after
  them. Put them first. The pattern matches any path component (`.git`
  anywhere); `--exclude-vcs` skips `.git`, `.svn` and friends;
  `--exclude-from=FILE` reads patterns from a file.

**Remember:** `--exclude` goes before the paths it applies to.
