find inbox -inum "$(stat -c %i inbox/*$'\n'*)" -delete
