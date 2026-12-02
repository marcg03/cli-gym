if jq -e '.features.search' config.json >/dev/null; then echo yes; else echo no; fi > out.txt
