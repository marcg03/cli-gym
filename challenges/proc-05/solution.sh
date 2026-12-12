ss -ltnpH 'sport = :8080' | sed 's/.*(("\([^"]*\)".*/\1/' > out.txt
