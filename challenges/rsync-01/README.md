# Answer: Copy a folder's contents

```sh
rsync -a site/ public/     # contents of site into public
rsync -a site public/      # creates public/site
```

- A trailing slash on the source means "its contents". `-a` (archive) =
  recursive + keep permissions, times, symlinks, owners. Add `-v` to list files.

**Remember:** `src/` = contents, `src` = the folder itself.
