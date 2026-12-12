`/srv/jail` holds a tiny system (busybox, with an empty `oldroot` folder). Start
`sleep 1000` in the background in a new mount namespace whose root is
`/srv/jail`, switched with `pivot_root` (not chroot), with the old root
unmounted so nothing of the machine stays visible.
