#!/usr/bin/env python3
import yaml

with open("inventory.yml") as f:
    inv = yaml.safe_load(f)
for name, host in sorted(inv["hosts"].items()):
    print(f"{name} {host['ip']}")
