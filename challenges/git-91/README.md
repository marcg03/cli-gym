# Answer: Overwrite a remote branch safely

```sh
git push --force-with-lease
```

- `--force` overwrites whatever is there, including a colleague's new commits.
  `--force-with-lease` refuses if the remote branch moved since your last fetch.

**Remember:** never `--force`, use `--force-with-lease`.
