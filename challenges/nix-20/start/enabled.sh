#!/usr/bin/env bash
jq -r '.services[] | select(.enabled) | .name' services.json
