# Answer: Sign a file with an SSH key

```sh
ssh-keygen -Y sign -f id_ana -n file release.tar
```

- The namespace (`file`, `git`, `email`...) is part of what is signed, so a
  signature made for one purpose can't be reused for another.
- git can sign commits and tags this way: `gpg.format ssh`,
  `user.signingkey ~/.ssh/id_ed25519.pub`.
- Ed25519 signatures are deterministic: signing twice gives the same file.

**Remember:** `ssh-keygen -Y sign -f KEY -n NAMESPACE FILE` writes FILE.sig.
