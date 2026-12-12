sed -i 's|    int n = 0;|    int n = 0;\n    char *save;|; s|strtok(line, " ")|strtok_r(line, " ", \&save)|; s|strtok(NULL, " ")|strtok_r(NULL, " ", \&save)|' words.c
