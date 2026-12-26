# Answer: Search only in folders with a given name

```sh
rg -n -g '**/tests/**' skip > out.txt
```

- The first `**/` is any depth above the folder, including none. The last `/**` is
  everything below it.
- `-g tests` finds nothing. To include, the glob has to match the files, not just
  their folder. To exclude, `-g '!tests'` is enough, because rg never enters it.
- `-g 'tests/**'` finds only the `tests` in the current folder.

**Remember:** `-g '**/name/**'` searches inside every folder with that name.
