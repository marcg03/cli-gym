ps -o etimes= -p "$(tr -d ' ' < app.pid)" | tr -d ' ' > out.txt
