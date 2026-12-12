is_even() { return $(( $1 % 2 )); }
while read -r n; do
  if is_even "$n"; then echo "$n"; fi
done < numbers.txt > out.txt
