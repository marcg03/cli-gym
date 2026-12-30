`alice`'s script `/home/alice/run.sh` starts the container `pinned`, tied to CPU 0. As `alice`
(`su - alice`), it fails: the controller `cpuset` is not available. The same `podman run` works
as root. Let `alice` run the script as it is, without root, and run it.
