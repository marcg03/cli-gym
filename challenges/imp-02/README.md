# Answer: Keep a folder across wiped boots

```sh
findmnt | grep persist                     # what survives today: /srv only
mkdir -p /persist/var/lib/app
cp -a /var/lib/app/. /persist/var/lib/app/ # copy first: the bind hides the old files
mount --bind /persist/var/lib/app /var/lib/app
```

- "My file vanished after a reboot" on such a system: the path isn't persisted.
  Check with `findmnt -T path`: if it's on the root filesystem, it's wiped.
- For good, add it to the list (fstab with `bind`, or NixOS
  `environment.persistence."/persist".directories`).

**Remember:** to persist: copy to `/persist/path`, then `mount --bind`.
