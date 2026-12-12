python3 -m build --no-isolation >/dev/null 2>&1 && twine check dist/* > out.txt
