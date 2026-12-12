jq -c 'with_entries(.key |= "app_" + .)' settings.json > out.txt
