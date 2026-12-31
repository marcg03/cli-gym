struct order { int id, qty, price, paid; };

struct order orders[300];

void close_day(void) {}

int main(void) {
    unsigned x = 17;
    for (int i = 0; i < 300; i++) {
        x = x * 1103515245u + 12345u;
        orders[i] = (struct order){1000 + i, 1 + (x >> 16) % 9, 50 + (x >> 20) % 700, (x >> 25) % 3 == 0};
    }
    close_day();
    return 0;
}
