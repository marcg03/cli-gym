sed -i "s,\./dump.*,sh -c './dump.sh | ./pack.sh'," run.sh
./run.sh
