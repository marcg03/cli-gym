#!/usr/bin/env bash
if gpg --batch --with-colons -k 03A00A327289CC4400F00B6019D4635ADC810F0F >/dev/null 2>&1; then echo "right"; exit 0; fi
echo "failed: Alin's key (03A00A327289CC4400F00B6019D4635ADC810F0F) is not in your keyring yet"; exit 1
