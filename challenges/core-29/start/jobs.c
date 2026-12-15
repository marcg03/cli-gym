#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct user { int uid; char name[16]; };
struct job { int id; struct user *owner; long *deadline; };

struct user *new_user(int uid, const char *name) {
    struct user *u = malloc(sizeof *u);
    u->uid = uid;
    strcpy(u->name, name);
    return u;
}

long remaining(struct job *j, long now) { return *j->deadline - now; }

int main(void) {
    long d1 = 900, d2 = 1200;
    struct job js[3] = {
        {11, new_user(1000, "theodora"), &d1},
        {12, new_user(1001, "marguerite"), NULL},
        {13, new_user(1002, "benedikt"), &d2},
    };
    for (int i = 0; i < 3; i++)
        printf("%d %ld\n", js[i].id, remaining(&js[i], 300));
    return 0;
}
