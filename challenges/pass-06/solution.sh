pass grep 2222 | head -n 1 | sed 's/\x1b\[[0-9;]*m//g; s/:$//' > entry.txt
