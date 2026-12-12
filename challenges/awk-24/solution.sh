awk '{$4 = toupper($4); print}' staff.txt > out.txt
