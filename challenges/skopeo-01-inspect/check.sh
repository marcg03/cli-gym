#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(skopeo inspect --config docker-archive:/srv/images/gym-app.tar | jq -r .created)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the image's creation date"
podman image exists localhost/gym-app:1 && fail "the image was loaded into podman"
true
echo right
