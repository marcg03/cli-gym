# Answer: Read a file your group may read

```sh
ls -l /srv/report.txt      # ----rw---- alice devs
chmod u+rw /srv/report.txt
```

- Kernel: the check picks one class and uses only its bits: if your filesystem
  uid is the owner, the owner bits decide, and the group bits are never looked
  at. Group bits apply only to non-owners in the group (the file's gid or any
  supplementary group), other bits to everyone else.
- So a mode like `0060` locks out the owner while the group gets in. Adding
  alice to more groups can't help.

**Remember:** first matching class wins: owner, else group, else other.
