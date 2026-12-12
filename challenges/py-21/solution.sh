python3 -m pdb -c continue -c 'p total' -c quit crash.py </dev/null 2>/dev/null | grep -Ex '[0-9]+' | tail -1 > out.txt
