# Answer: Run a command as another user

```sh
sudo -u alice cat /home/alice/notes > out.txt
sudo -u alice -i        # a login shell as alice
sudo -i                 # a root shell
```

- Without `-u`, sudo runs as root. Root can read the file anyway; `-u` matters
  when a command must create files owned by that user or use their environment.

**Remember:** `sudo -u user command`.
