#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f id_old ] && [ -f id_old.pub ] || fail "id_old or id_old.pub is missing"
[ "$(cut -d' ' -f1,2 id_old.pub)" = "$(cut -d' ' -f1,2 "$CHALLENGE/start/id_old.pub")" ] || fail "id_old.pub holds another key now"
[ "$(cut -d' ' -f3 id_old.pub)" = ana@gym ] || fail "id_old.pub's comment is $(cut -d' ' -f3- id_old.pub)"
[ "$(ssh-keygen -y -f id_old | cut -d' ' -f3-)" = ana@gym ] || fail "the private key id_old still has the old comment"
echo right
