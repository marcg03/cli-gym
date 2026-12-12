Start `sleep 1000` in the background, in a new mount namespace where `/srv` is an
empty tmpfs. On the machine, `/srv` keeps its files.
