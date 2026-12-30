`report.sh` sorts a table but keeps its header line on top. It prints every row
when it reads from a file (`./report.sh < sales.csv`), but hundreds of rows are
missing when it reads from a pipe:

    zcat sales.csv.gz | ./report.sh

Fix `report.sh` so that no row gets lost there either. Keep the `sort` line as it
is: it must still read the rows itself from the script's standard input. Then save
the output of the command above to `report.csv`.
