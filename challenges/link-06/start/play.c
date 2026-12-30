#include <dlfcn.h>
#include <stdio.h>

int main(void) {
    void *game = dlopen("./game.so", RTLD_NOW);
    if (!game) {
        fprintf(stderr, "%s\n", dlerror());
        return 1;
    }
    void (*update)(void) = (void (*)(void))dlsym(game, "update");
    update();
    return 0;
}
