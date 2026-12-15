# Answer: Find who signed a file

```sh
ssh-keygen -Y find-principals -s tool.tar.sig -f allowed_signers > out.txt
```

- allowed_signers lines are `IDENTITY KEYTYPE KEY` (optionally with
  `namespaces="file"` before the key type).
- It only matches the key in the signature against the list; it doesn't
  check the file. To verify the content too:
  `ssh-keygen -Y verify -f allowed_signers -I cy@gym -n file -s tool.tar.sig < tool.tar`
  (prints `Good "file" signature for cy@gym...`, exit 0; 255 when bad).

**Remember:** `ssh-keygen -Y find-principals -s SIG -f allowed_signers` names the signer.
