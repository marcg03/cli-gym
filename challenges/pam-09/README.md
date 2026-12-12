# Answer: Allow su only for wheel

```sh
sed -i '/pam_rootok.so/a auth required pam_wheel.so use_uid' /etc/pam.d/su
```

```
auth sufficient .../pam_rootok.so
auth required pam_wheel.so use_uid
auth sufficient .../pam_unix.so likeauth try_first_pass
```

- It must come before the `sufficient` `pam_unix` line: once that succeeds, the
  rest of `auth` is skipped. After `pam_rootok`, so root is never asked.
- `use_uid` checks the user running su (its real uid); without it, the login
  name. `root_only` limits it to su to root; `group=NAME` uses another group.
- `/etc/pam.d/su` is a link into the read-only store on NixOS: `sed -i` writes a
  new file in its place, an editor can't save through the link. The next
  `nixos-rebuild switch` puts the link back; the NixOS way is
  `security.pam.services.su.requireWheel = true;`.

**Remember:** `auth required pam_wheel.so use_uid`, right after `pam_rootok`.
