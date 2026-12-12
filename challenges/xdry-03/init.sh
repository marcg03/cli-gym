mkdir -p src/docs dst
echo a > src/a.txt; echo b > src/b.txt; echo c > src/docs/c.md
cp -p src/a.txt dst/a.txt
touch -r src dst
