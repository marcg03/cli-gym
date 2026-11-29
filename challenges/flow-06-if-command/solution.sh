if grep -q ERROR app.log; then echo 'errors found' > out.txt; fi
