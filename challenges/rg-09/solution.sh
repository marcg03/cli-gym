rg -oN --no-filename -P 'def \w+(?=\(user)' src | sed 's/^def //' > out.txt
