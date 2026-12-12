for p in $(cat candidates.txt); do
  if echo "$p" | pamtester login dave authenticate; then echo "$p" > out.txt; fi
done
