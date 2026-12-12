# Answer: Find what an overlay deleted

```sh
find /srv/ovl/upper -type c -printf '%f\n' > out.txt
ls -l /srv/ovl/upper     # c--------- 0, 0 old.log
```

- Deleting a lower file leaves a "whiteout" in the upper layer: a character
  device 0/0 with the same name, which hides the lower file. A deleted folder
  gets the `trusted.overlay.opaque` attribute instead.

**Remember:** Whiteouts: character devices 0/0 in the upper layer.
