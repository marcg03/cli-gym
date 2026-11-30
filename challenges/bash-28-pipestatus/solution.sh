grep ERROR app.log | sort | head -n 3
echo "${PIPESTATUS[0]}" > out.txt
