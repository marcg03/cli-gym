# skopeo

## what
What is skopeo?
---
A tool to inspect, copy, sign and delete container images where they are,
without a daemon or local store: `skopeo inspect`, `copy`, `sync`, `list-tags`,
`delete`.

## transports
Which image transports does skopeo understand?
---
`docker://` (a registry), `docker-archive:` (a `docker save` tar),
`oci:` (an OCI layout folder), `oci-archive:`, `containers-storage:` (podman's
store), `dir:` and `docker-daemon:`.

## digest (medium)
What is an image digest?
---
The sha256 of its manifest (`@sha256:...`): it names one exact image, unlike a
tag, which can move. `skopeo inspect` shows it for registry images.

## oci-layout (medium)
What is in an OCI image layout folder?
---
`oci-layout` (version), `index.json` (the manifests and their tags) and
`blobs/sha256/` (manifests, configs and layer tarballs, by digest).

## nix-images (medium)
How does Nix build container images?
---
`dockerTools.buildImage` (or `buildLayeredImage`, one layer per store path for
better sharing) makes a docker archive from Nix packages, with no Dockerfile
and no daemon, reproducibly (dates at the epoch). `streamLayeredImage` pipes it
into `podman load`.
