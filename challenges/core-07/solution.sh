file core.2 | sed -n "s/.*from '\([^' ]*\).*/\1/p" | xargs basename > out.txt
