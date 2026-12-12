static int round_cents(int c) { return (c + 50) / 100 * 100; }

int shop_total(int a, int b) { return round_cents(a + b); }
int shop_open(void) { return 1; }
void shop_close(void) { }
static int unused_helper(void) { return 0; }
