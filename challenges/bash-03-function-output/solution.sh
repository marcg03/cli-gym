double() { echo $(( $1 * 2 )); }
n=$(double 21)
echo "n is $n" > out.txt
