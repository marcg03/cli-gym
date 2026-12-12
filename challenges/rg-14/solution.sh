rg --no-filename -o -r '$1' '^version = "([^"]+)"' crates < /dev/null | sort > out.txt
