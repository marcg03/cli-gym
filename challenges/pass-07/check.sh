#!/usr/bin/env bash
code=$(pass otp otp/github 2>&1) || { echo "failed: pass otp otp/github doesn't give a code yet:"; echo "  $code"; exit 1; }
uri=$(cat "$CHALLENGE/start/github-2fa.txt")
pass show otp/github 2>/dev/null | grep -qxF "$uri" || { echo "failed: otp/github doesn't hold the URI from github-2fa.txt"; exit 1; }
echo "right: the code now is $code"
