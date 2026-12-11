`su` should be limited to members of `wheel`, and `/etc/pam.d/su` has
`pam_wheel` for it, yet `bob`, who isn't one, can still su to root with root's
password. Fix it.
