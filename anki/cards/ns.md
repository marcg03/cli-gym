# Namespaces

## uts
What does a UTS namespace isolate?
---
Two names: the hostname and the NIS domain name (`sethostname`,
`setdomainname`, as `uname -n` shows). A process in a new UTS namespace can
rename its host without touching the real one.

## uts-name (medium)
Why is it called UTS?
---
From `struct utsname`, the result of `uname(2)`: UTS is "UNIX Time-sharing
System". The struct holds the system name, node name (hostname), release,
version and machine; only the node name and domain name are per namespace.
