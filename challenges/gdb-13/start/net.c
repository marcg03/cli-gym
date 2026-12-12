struct packet {
    char kind;
    int length;
    char flag;
    double stamp;
};

struct packet last;

int main(void) {
    last.kind = 'A';
    return 0;
}
