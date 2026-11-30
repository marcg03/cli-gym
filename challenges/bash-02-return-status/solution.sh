is_even() { return $(( $1 % 2 )); }
for n in 4 7; do
  if is_even "$n"; then echo "$n is even"; else echo "$n is odd"; fi
done > out.txt
