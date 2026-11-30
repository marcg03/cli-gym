for f in report-1.txt report-2.txt report-3.txt; do if gpg -q --verify $f.sig $f 2>/dev/null; then echo $f; fi; done > out.txt
