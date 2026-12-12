unsigned checksum(const char *s) { unsigned h = 0; while (*s) h = h * 33 + *s++; return h; }

int main(void) { return checksum("gym") & 1; }
