# Answer: Inspect an image file without loading it

```sh
skopeo inspect --config docker-archive:/srv/images/gym-app.tar | jq -r .created > out.txt
# 1970-01-01T00:00:01Z
```

- skopeo works on images where they are, named by transport: `docker://`
  (registry), `docker-archive:`, `oci:`, `oci-archive:`, `containers-storage:`,
  `dir:`. `inspect` shows the manifest summary, `--config` the image config.
- Nix's `dockerTools` sets the date to the epoch so the image is reproducible.

**Remember:** `skopeo inspect [--config] TRANSPORT:REF`.
