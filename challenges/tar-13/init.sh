mkdir dist
echo bin > dist/app
find . -exec touch -h -d 2026-01-01 {} +
tar -cf dist.tar dist
rm -r dist
