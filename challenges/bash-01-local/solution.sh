x=outer
f() { local x=inner; }
f
echo "$x" > out.txt
