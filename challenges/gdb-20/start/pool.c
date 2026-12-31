#include <stdio.h>

long used;

void take(int bytes) { used += bytes; }

void load_font(int i) { take(300 + i * 7 % 50); }
void draw_text(int i) { take(12 + i % 5); }
void play_sound(int i) { take(90 + i * 3 % 11); }

int main(void) {
    for (int i = 0; i < 60; i++) {
        draw_text(i);
        if (i % 4 == 0)
            play_sound(i);
        if (i % 20 == 0)
            load_font(i);
        if (i % 9 == 0)
            take(1000);
    }
    printf("used %ld\n", used);
    return 0;
}
