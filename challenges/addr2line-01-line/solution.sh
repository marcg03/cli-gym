addr2line -e app "$(grep -o '0x[0-9a-f]*' crash.log)" | sed 's/.*://; s/ .*//' > out.txt
