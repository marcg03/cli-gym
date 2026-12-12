# Answer: Make a service read its new config

```sh
echo 'hello world' > greeter.conf
systemctl restart greeter
```

- A service reads its config when it starts. Editing the file changes nothing
  until a restart.
- Some services support `systemctl reload name`, which rereads the config without
  stopping.

**Remember:** after editing config, `systemctl restart name`.
