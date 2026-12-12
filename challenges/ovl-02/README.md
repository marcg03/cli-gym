# Answer: See where an overlay writes a change

```sh
sed -i 's/80/8080/' /srv/ovl/merged/app.conf
grep -rl 8080 /srv/ovl/upper /srv/ovl/lower > out.txt      # /srv/ovl/upper/app.conf
```

- Writing to a lower file first copies it whole into the upper layer ("copy
  up"); the lower one never changes. Big files make first writes slow.

**Remember:** Overlay writes copy the file up; the lower layer never changes.
