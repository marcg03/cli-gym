# Answer: Copy a folder's contents into another with cp

```sh
cp -r site/. public/
```

- When the target folder exists, `cp -r site public` puts the folder itself
  inside: `public/site/index.html`, with or without a trailing slash on `site`.
  `site/.` means "the contents", hidden files included. `cp -r site/* public/`
  misses `.htaccess`.
- rsync is different: `rsync -a site/ public/` copies the contents, `rsync -a
  site public/` the folder. The trailing slash matters only to rsync.

**Remember:** `cp -r src/. dst/` copies the contents; to rsync the trailing slash does that.
