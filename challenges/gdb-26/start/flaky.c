#include <stdio.h>
#include <sys/random.h>

int print_ticket(int ticket) {
    int *slot = ticket % 1000 == 319 ? NULL : &ticket;
    return *slot;
}

int main(void) {
    unsigned r;
    if (getrandom(&r, sizeof r, 0) != sizeof r)
        return 1;
    int ticket = 7000 + (r % 20) * 13 + 72;
    printf("printed %d\n", print_ticket(ticket));
    return 0;
}
