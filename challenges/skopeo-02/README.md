# Answer: Convert an image to an OCI layout

```sh
skopeo copy docker-archive:/srv/images/gym-app.tar oci:/root/oci:gym-app:1
ls /root/oci       # blobs  index.json  oci-layout
```

- `skopeo copy SRC DEST` converts between any two transports. An OCI layout is
  a folder of content-addressed blobs plus `index.json`: what registries and
  `umoci` or `crun` tooling build on.

**Remember:** `skopeo copy SRC DEST` between transports.
