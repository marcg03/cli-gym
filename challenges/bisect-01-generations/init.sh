# Builds 64 generations of an app's config: each changes one setting of the
# one before. test-gen needs the execute bit.
chmod +x test-gen
[ -e /usr/bin/env ] || sed -i "1s|^#!/usr/bin/env bash|#!$(command -v bash)|" test-gen
workers=4 timeout=30 cache_mb=256 log_level=warn max_body=64m
for n in $(seq 1 64); do
  case $n in
  17) max_body=32m ;; 29) max_body=16m ;; 41) max_body=4m ;; 53) max_body=2m ;;
  *) case $((n % 4)) in
    0) workers=$((2 + n % 7)) ;;
    1) timeout=$((20 + (n * 7) % 40)) ;;
    2) cache_mb=$((128 * (1 + (n / 4) % 4))) ;;
    3) case $((n % 3)) in 0) log_level=info ;; 1) log_level=warn ;; 2) log_level=debug ;; esac ;;
  esac ;;
  esac
  mkdir -p gens/$n
  printf '%s\n' "workers=$workers" "timeout=$timeout" "cache_mb=$cache_mb" \
    "log_level=$log_level" "max_body=$max_body" > gens/$n/config.ini
done
