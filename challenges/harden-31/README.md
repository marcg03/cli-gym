# Answer: Make a service's new files private

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   UMask=0077
systemctl restart app
```

- Services start with umask `0022` (files `644`). `0077` gives `600`.

**Remember:** `UMask=0077`.
