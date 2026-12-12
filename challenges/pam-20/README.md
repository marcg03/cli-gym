# Answer: Fix a jump that skips too little

```
auth  [success=2 default=ignore]  pam_unix.so          # was success=1
auth  optional                    pam_exec.so quiet /usr/local/bin/su-failed
auth  requisite                   pam_deny.so
auth  required                    pam_permit.so
```

- `[value=action ...]`: for each result of the module, what to do. A number N
  means "fine, and skip the next N lines"; `ignore` means the result doesn't
  count; `default` covers every result not listed.
- With `success=1`, a right password skipped only the new `pam_exec` line and
  landed on `pam_deny`. Every line added inside a jump shifts its target.
- This is the layout of Debian's `common-auth`: the jump lands on `pam_permit`,
  a failure falls through to `pam_deny`. `pam-auth-update` writes those numbers;
  hand edits must recount them.

**Remember:** `[success=N default=ignore]` skips N lines: count them after every edit.
