sed -i 's/^head -n 1$/read -r header; echo "$header"/' report.sh
zcat sales.csv.gz | ./report.sh > report.csv
