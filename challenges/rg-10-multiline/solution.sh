rg -U -oN --no-filename 'def (\w+)\(.*\n\s*print\(' -r '$1' src/db.py > out.txt
