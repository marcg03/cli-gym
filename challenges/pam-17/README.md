# Answer: Fix su accepting any password

```sh
grep auth /etc/pam.d/su       # auth sufficient pam_permit.so
sed -i '/pam_permit.so/d' /etc/pam.d/su
```

- `pam_permit` always succeeds, and `sufficient` ends the step on success:
  everyone gets in, the password is asked for nothing.
- Its legitimate place is at the end of a step where every real check came
  before, for example after a `[success=1 default=ignore]` jump.
- Root needing no password is `pam_rootok`, which checks only that the caller's
  real uid is 0.

**Remember:** `sufficient pam_permit.so` above the real check lets everyone in.
