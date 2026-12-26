# Answer: An exclusion that stops working from another folder

```sh
rg -n -g '!/shop/dist' price shop > out.txt
```

- A `-g` glob with a slash starts at the folder you are in, not at the folder you
  search. `/dist` meant `./dist`, which doesn't exist here.
- `-g '!dist'` works from anywhere, but it would skip `shop/src/dist` too.
- A `.gitignore` or `.ignore` file is different: its globs start at the folder
  the file is in.

**Remember:** `-g` globs with a slash start at the current folder.
