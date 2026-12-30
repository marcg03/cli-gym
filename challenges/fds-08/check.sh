#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qx 'sort -t, -k3,3nr' report.sh || fail "the sort line of report.sh changed"
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
zcat sales.csv.gz > "$work/sales.csv"
{ sed 1q "$work/sales.csv"; tail -n +2 "$work/sales.csv" | sort -t, -k3,3nr; } > "$work/want"
rows() { echo "$(($(wc -l < "$1") - 1)) of $(($(wc -l < "$work/want") - 1)) rows"; }
zcat sales.csv.gz | ./report.sh > "$work/pipe" 2>/dev/null
cmp -s "$work/want" "$work/pipe" || fail "from a pipe, report.sh prints $(rows "$work/pipe"), or not in order with the header on top"
./report.sh < "$work/sales.csv" > "$work/file" 2>/dev/null
cmp -s "$work/want" "$work/file" || fail "from a file, report.sh prints $(rows "$work/file"), or not in order with the header on top"
cmp -s "$work/want" report.csv || fail "report.csv does not hold the whole report"
echo right
