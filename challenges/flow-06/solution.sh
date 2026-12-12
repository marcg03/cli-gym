if grep -q ERROR app.log; then echo 'errors found'; else echo 'no errors'; fi > out.txt
