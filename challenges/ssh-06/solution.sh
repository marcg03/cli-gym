ssh -G db1 | awk '$1 == "user" {print $2}' > out.txt
