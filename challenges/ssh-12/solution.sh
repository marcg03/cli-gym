ssh-keygen -Lf id_ana-cert.pub | sed -n '/Principals:/,/Critical/p' | sed '1d;$d' | tr -d ' \t' > out.txt
