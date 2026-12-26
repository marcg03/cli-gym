void drop(char *p) {
    free(p);
    p = 0;
}
