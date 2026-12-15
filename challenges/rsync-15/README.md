# Answer: Copy files keeping their full path

```sh
rsync -aR site/img/logo.png site/about.html pack/
```

- `-R` sends each source path as given, folders included. A `/./` in it
  marks where the kept part starts: `rsync -R site/./img/logo.png pack/`
  gives `pack/img/logo.png`.

**Remember:** `rsync -R` (`--relative`).
