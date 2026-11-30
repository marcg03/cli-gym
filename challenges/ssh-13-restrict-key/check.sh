#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
l=$(grep -F "$(cut -d' ' -f2 id_ci.pub)" authorized_keys 2>/dev/null) || fail "the key is not in authorized_keys"
o=${l%% ssh-ed25519*}
case ",$o," in *,restrict,*) ;; *) fail "it can still forward or get a terminal" ;; esac
case "$o" in *'from="10.0.0.0/8"'*) ;; *) fail "it is not limited to 10.0.0.0/8" ;; esac
case "$o" in *'command="/usr/local/bin/backup"'*) ;; *) fail "it can run any command" ;; esac
ssh-keygen -lf authorized_keys >/dev/null 2>&1 || fail "ssh-keygen cannot parse authorized_keys"
echo right
