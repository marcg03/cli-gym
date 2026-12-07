#include <stdio.h>
#include <string.h>

struct account { const char *name; long balance; };

struct account accounts[] = {{"checking", 1200}, {"rent", -800}};

struct account *lookup(const char *name) {
    for (int i = 0; i < 2; i++)
        if (strcmp(accounts[i].name, name) == 0)
            return &accounts[i];
    return NULL;
}

void post_entry(struct account *acct, long amount) { acct->balance += amount; }

int main(void) {
    post_entry(lookup("checking"), -150);
    post_entry(lookup("savings"), 150);
    printf("posted\n");
    return 0;
}
