# A repository with files that can't be split by looking at their text: one holds a
# line like the stream's own headers, one binary data, one nothing, one no newline.
git init -q -b main site
(
  cd site
  { seq 3000; echo "0123456789012345678901234567890123456789 blob 12"; echo end; } > notes.txt
  { printf '\0\1\2\n\n\0'; seq 500 | gzip -n; printf '\n\n'; } > logo.bin
  : > empty.conf
  printf 'no newline at the end' > version
  git add .
  git -c user.name=gym -c user.email=gym@localhost commit -qm "site"
  git ls-files -s | cut -d' ' -f2 > ../ids.txt
)
