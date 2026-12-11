# Answer: Run a container as a systemd service

```sh
mkdir -p /etc/containers/systemd
cat > /etc/containers/systemd/web.container <<'END'
[Container]
Image=localhost/gym-app:1
Exec=sleep 1000
END
systemctl daemon-reload        # the Quadlet generator writes web.service
systemctl start web
```

- Quadlet turns `.container`, `.volume`, `.network`, `.pod` and `.kube` files
  into units at `daemon-reload` (rootless: `~/.config/containers/systemd/`).
  It replaces `podman generate systemd`.
- `systemctl cat web` shows the generated `podman run` line.

**Remember:** Quadlet: `/etc/containers/systemd/NAME.container`, then `daemon-reload`.
