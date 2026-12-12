# Answer: Run a rootless container

```sh
su - alice
podman load -i /srv/images/gym-app.tar
podman run -d --name web gym-app:1 sleep 1000
ps -o user,cmd -C sleep        # alice ... sleep 1000
```

- Each user has their own podman images and containers
  (`~/.local/share/containers`): root's images are not alice's. The container
  runs as alice on the machine, root only in its user namespace.

**Remember:** Rootless podman: per-user store, runs as you.
