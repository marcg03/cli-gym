struct job { int prio; struct job *next; };

struct job w5 = {40, 0}, w4 = {7, &w5}, w3 = {19, &w4}, w2 = {3, &w3}, w1 = {28, &w2};
struct job r2 = {66, 0}, r1 = {51, &r2};
struct job *waiting = &w1, *running = &r1, *failed = 0;

int main(void) { return 0; }
