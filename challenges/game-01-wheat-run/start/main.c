// Wheat Run: slide the farmer across the field until a hedge stops him.
// Every tile he crosses is harvested. Harvest the whole field.
#include "raylib.h"
#include <math.h>
#include <stdlib.h>
#include <string.h>

#define N 11            // the field is N x N tiles, hedges included
#define PX 3            // screen pixels per art pixel
#define TILE (16 * PX)  // tile size on screen
#define TOP 64          // height of the top bar
#define BOTTOM 32       // height of the bottom bar
#define PAR 20          // fewest slides that harvest the whole field
#define SPEED 16.0f     // slide speed, tiles per second
#define MAXUNDO 256
#define MAXPARTS 512

// # hedge, . wheat, F farmer (starts on a harvested tile)
static const char *LEVEL[N] = {
    "###########",
    "#F....#...#",
    "#.###.#.#.#",
    "#.#.....#.#",
    "#.#.###.#.#",
    "#...#.....#",
    "###.#.###.#",
    "#...#...#.#",
    "#.#####.#.#",
    "#.......#.#",
    "###########",
};

// ---- Pixel art -----------------------------------------------------------

static const char *WHEAT[16] = {
    "................",
    "...Y.......Y....",
    "..yYy.....yYy...",
    "..yoy..Y..yoy...",
    "..yYy.yYy.yYy...",
    "..oyo.yoy.oyo...",
    "...o..yYy..o....",
    "...g..oyo..g....",
    "...g...o...g....",
    "...g...g...g....",
    "....g..g..g.....",
    "....g..g..g.....",
    "....g..g..g.....",
    ".....g.g.g......",
    ".....g.g.g......",
    "......ggg.......",
};

static const char *FARMER[16] = {
    "................",
    "......hhhh......",
    ".....hhhhhh.....",
    "...hhHHHHHHhh...",
    "..hhhhhhhhhhhh..",
    ".....ssssss.....",
    ".....sssese.....",
    ".....ssssss.....",
    "....rruuuurr....",
    "...srruUUurrs...",
    "...s.uuuuuu.s...",
    ".....uuuuuu.....",
    ".....uu..uu.....",
    ".....UU..UU.....",
    "....kkk..kkk....",
    "................",
};

static Color pal(char c) {
    switch (c) {
    case 'Y': return (Color){ 252, 224, 128, 255 };
    case 'y': return (Color){ 232, 188, 82, 255 };
    case 'o': return (Color){ 178, 126, 48, 255 };
    case 'g': return (Color){ 160, 150, 64, 255 };
    case 'h': return (Color){ 236, 202, 112, 255 };
    case 'H': return (Color){ 168, 70, 50, 255 };
    case 's': return (Color){ 240, 190, 150, 255 };
    case 'e': return (Color){ 40, 30, 30, 255 };
    case 'r': return (Color){ 200, 62, 52, 255 };
    case 'u': return (Color){ 64, 96, 176, 255 };
    case 'U': return (Color){ 40, 62, 122, 255 };
    case 'k': return (Color){ 70, 46, 30, 255 };
    default: return BLANK;
    }
}

static Texture2D sprite(const char **rows) {
    Image img = GenImageColor(16, 16, BLANK);
    for (int y = 0; y < 16; y++)
        for (int x = 0; x < 16; x++) ImageDrawPixel(&img, x, y, pal(rows[y][x]));
    Texture2D t = LoadTextureFromImage(img);
    UnloadImage(img);
    return t;
}

static unsigned hash(int x, int y, int s) {
    unsigned h = (unsigned)x * 374761393u + (unsigned)y * 668265263u + (unsigned)s * 1442695041u;
    h = (h ^ (h >> 13)) * 1274126177u;
    return h ^ (h >> 16);
}

enum { SOIL, STUBBLE, HEDGE };

// Ground tiles are drawn from a few rules plus noise, in 3 variants each.
static Texture2D ground(int kind, int variant) {
    Image img = GenImageColor(16, 16, BLANK);
    for (int y = 0; y < 16; y++)
        for (int x = 0; x < 16; x++) {
            unsigned h = hash(x, y, kind * 7 + variant);
            Color c;
            if (kind == SOIL) {
                c = (Color){ 122, 86, 52, 255 };
                if (y % 4 == 3) c = (Color){ 98, 68, 42, 255 };
                else if (h % 9 == 0) c = (Color){ 142, 102, 62, 255 };
            } else if (kind == STUBBLE) {
                c = (Color){ 168, 132, 80, 255 };
                if (y % 4 == 3) c = (Color){ 150, 114, 68, 255 };
                if (h % 11 == 0 && y > 0) {
                    c = (Color){ 214, 178, 104, 255 };
                    ImageDrawPixel(&img, x, y - 1, (Color){ 236, 204, 128, 255 });
                }
            } else {
                c = (Color){ 58, 112, 52, 255 };
                if (h % 5 == 0) c = (Color){ 88, 150, 68, 255 };
                else if (h % 7 == 0) c = (Color){ 38, 82, 40, 255 };
                if (y == 0 && h % 2) c = (Color){ 96, 160, 74, 255 };
                if (y >= 14) c = (Color){ 30, 64, 34, 255 };
            }
            Color old = GetImageColor(img, x, y);
            if (old.a == 0) ImageDrawPixel(&img, x, y, c);
        }
    Texture2D t = LoadTextureFromImage(img);
    UnloadImage(img);
    return t;
}

// ---- Game state ----------------------------------------------------------

typedef struct {
    int x, y;
    bool done[N][N];
    int moves;
} State;

typedef struct { Vector2 p, v; float life; Color c; } Part;

static State s, undo[MAXUNDO];
static int nundo;
static float cut[N][N];      // harvest animation, 0..1
static float phase[N][N];
static Part parts[MAXPARTS];
static int nparts;

static bool wall(int x, int y) { return x < 0 || y < 0 || x >= N || y >= N || LEVEL[y][x] == '#'; }

static void reset(void) {
    memset(&s, 0, sizeof s);
    for (int y = 0; y < N; y++)
        for (int x = 0; x < N; x++)
            if (LEVEL[y][x] == 'F') { s.x = x; s.y = y; s.done[y][x] = true; }
    for (int y = 0; y < N; y++)
        for (int x = 0; x < N; x++) cut[y][x] = s.done[y][x] ? 1 : 0;
    nundo = 0;
}

static int left(void) {
    int n = 0;
    for (int y = 0; y < N; y++)
        for (int x = 0; x < N; x++) n += !wall(x, y) && !s.done[y][x];
    return n;
}

static int total(void) {
    int n = 0;
    for (int y = 0; y < N; y++)
        for (int x = 0; x < N; x++) n += !wall(x, y);
    return n;
}

static Vector2 tilePos(float x, float y) { return (Vector2){ x * TILE, TOP + y * TILE }; }

static void burst(int x, int y) {
    Vector2 c = tilePos(x + 0.5f, y + 0.5f);
    for (int i = 0; i < 10 && nparts < MAXPARTS; i++) {
        float a = GetRandomValue(0, 628) / 100.0f, sp = GetRandomValue(40, 160);
        parts[nparts++] = (Part){ c, { cosf(a) * sp, sinf(a) * sp - 120 }, 0.6f + GetRandomValue(0, 40) / 100.0f,
                                  GetRandomValue(0, 1) ? pal('Y') : pal('y') };
    }
}

// ---- Main ----------------------------------------------------------------

int main(void) {
    InitWindow(N * TILE, TOP + N * TILE + BOTTOM, "Wheat Run");
    SetTargetFPS(60);

    Texture2D wheat = sprite(WHEAT), farmer = sprite(FARMER);
    Texture2D tiles[3][3];
    for (int k = 0; k < 3; k++)
        for (int v = 0; v < 3; v++) tiles[k][v] = ground(k, v);

    Shader wheatSh = LoadShader("wheat.vs", "sprite.fs");
    Shader farmerSh = LoadShader("farmer.vs", "sprite.fs");
    int wTime = GetShaderLocation(wheatSh, "time"), wSize = GetShaderLocation(wheatSh, "size");
    int fTime = GetShaderLocation(farmerSh, "time"), fDir = GetShaderLocation(farmerSh, "dir");
    int fCenter = GetShaderLocation(farmerSh, "center"), fLand = GetShaderLocation(farmerSh, "land");
    float size = TILE + 6;
    SetShaderValue(wheatSh, wSize, &size, SHADER_UNIFORM_FLOAT);

    for (int y = 0; y < N; y++)
        for (int x = 0; x < N; x++) phase[y][x] = (hash(x, y, 99) % 1000) / 1000.0f;
    reset();

    Vector2 pos = { s.x, s.y };     // farmer position in tiles, animated
    int dx = 0, dy = 0;             // current slide, 0 0 when standing
    int queued = -1;                // a key pressed during a slide
    float land = 0, winT = 0;
    bool faceLeft = false;
    const int KX[4] = { 1, -1, 0, 0 }, KY[4] = { 0, 0, 1, -1 };

    while (!WindowShouldClose()) {
        float dt = GetFrameTime(), t = GetTime();

        // Input
        int key = -1;
        if (IsKeyPressed(KEY_RIGHT) || IsKeyPressed(KEY_D)) key = 0;
        if (IsKeyPressed(KEY_LEFT) || IsKeyPressed(KEY_A)) key = 1;
        if (IsKeyPressed(KEY_DOWN) || IsKeyPressed(KEY_S)) key = 2;
        if (IsKeyPressed(KEY_UP) || IsKeyPressed(KEY_W)) key = 3;
        if (IsKeyPressed(KEY_R)) { reset(); pos = (Vector2){ s.x, s.y }; dx = dy = 0; queued = -1; winT = 0; }
        if (IsKeyPressed(KEY_Z) && nundo > 0 && dx == 0 && dy == 0) {
            s = undo[--nundo];
            for (int y = 0; y < N; y++)
                for (int x = 0; x < N; x++)
                    if (!s.done[y][x]) cut[y][x] = 0;
            pos = (Vector2){ s.x, s.y };
            winT = 0;
        }
        if (key >= 0) queued = key;

        // Start a slide
        if (dx == 0 && dy == 0 && queued >= 0 && left() > 0) {
            int kx = KX[queued], ky = KY[queued];
            queued = -1;
            if (!wall(s.x + kx, s.y + ky)) {
                if (nundo < MAXUNDO) undo[nundo++] = s;
                s.moves++;
                dx = kx; dy = ky;
                if (kx) faceLeft = kx < 0;
            }
        }

        // Slide, harvesting each tile as the farmer reaches it
        if (dx || dy) {
            pos.x += dx * SPEED * dt;
            pos.y += dy * SPEED * dt;
            for (;;) {
                int nx = s.x + dx, ny = s.y + dy;
                bool reached = dx ? (dx > 0 ? pos.x >= nx : pos.x <= nx) : (dy > 0 ? pos.y >= ny : pos.y <= ny);
                if (!reached) break;
                s.x = nx; s.y = ny;
                if (!s.done[ny][nx]) { s.done[ny][nx] = true; burst(nx, ny); }
                if (wall(s.x + dx, s.y + dy)) {
                    pos = (Vector2){ s.x, s.y };
                    dx = dy = 0;
                    land = 1;
                    break;
                }
            }
        }
        land = fmaxf(0, land - dt * 5);

        for (int y = 0; y < N; y++)
            for (int x = 0; x < N; x++)
                if (s.done[y][x] && cut[y][x] < 1) cut[y][x] = fminf(1, cut[y][x] + dt * 4);

        for (int i = 0; i < nparts; i++) {
            parts[i].life -= dt;
            if (parts[i].life <= 0) { parts[i--] = parts[--nparts]; continue; }
            parts[i].v.y += 500 * dt;
            parts[i].p.x += parts[i].v.x * dt;
            parts[i].p.y += parts[i].v.y * dt;
        }

        bool won = left() == 0 && dx == 0 && dy == 0;
        if (won) winT += dt;

        // Draw
        BeginDrawing();
        ClearBackground((Color){ 34, 52, 30, 255 });

        for (int y = 0; y < N; y++)
            for (int x = 0; x < N; x++) {
                int v = hash(x, y, 5) % 3;
                int k = wall(x, y) ? HEDGE : s.done[y][x] && cut[y][x] > 0.5f ? STUBBLE : SOIL;
                DrawTextureEx(tiles[k][v], tilePos(x, y), 0, PX, WHITE);
            }

        // Wheat, back to front, a little taller than a tile so rows overlap.
        float tt = t;
        SetShaderValue(wheatSh, wTime, &tt, SHADER_UNIFORM_FLOAT);
        BeginShaderMode(wheatSh);
        for (int y = 0; y < N; y++)
            for (int x = 0; x < N; x++) {
                if (wall(x, y) || cut[y][x] >= 1) continue;
                Vector2 p = tilePos(x, y);
                Color params = { (unsigned char)(cut[y][x] * 255), (unsigned char)(phase[y][x] * 255), 0, 255 };
                DrawTexturePro(wheat, (Rectangle){ 0, 0, 16, 16 }, (Rectangle){ p.x, p.y - 6, TILE, size }, (Vector2){ 0 }, 0, params);
            }
        EndShaderMode();

        for (int i = 0; i < nparts; i++)
            DrawRectangle(parts[i].p.x, parts[i].p.y, PX, PX, Fade(parts[i].c, fminf(1, parts[i].life * 2)));

        // Farmer and his shadow
        Vector2 fp = tilePos(pos.x, pos.y);
        DrawEllipse(fp.x + TILE / 2, fp.y + TILE - 5, TILE * 0.3f, 5, Fade(BLACK, 0.3f));
        Vector2 d = { dx, dy }, feet = { fp.x + TILE / 2, fp.y + TILE };
        SetShaderValue(farmerSh, fTime, &tt, SHADER_UNIFORM_FLOAT);
        SetShaderValue(farmerSh, fDir, &d, SHADER_UNIFORM_VEC2);
        SetShaderValue(farmerSh, fCenter, &feet, SHADER_UNIFORM_VEC2);
        SetShaderValue(farmerSh, fLand, &land, SHADER_UNIFORM_FLOAT);
        BeginShaderMode(farmerSh);
        DrawTexturePro(farmer, (Rectangle){ 0, 0, faceLeft ? -16 : 16, 16 }, (Rectangle){ fp.x, fp.y - 4, TILE, TILE },
                       (Vector2){ 0 }, 0, WHITE);
        EndShaderMode();

        // Top bar: title, progress, moves
        DrawRectangle(0, 0, GetScreenWidth(), TOP, (Color){ 92, 60, 36, 255 });
        DrawRectangle(0, TOP - 4, GetScreenWidth(), 4, (Color){ 60, 38, 24, 255 });
        DrawText("WHEAT RUN", 14, 12, 20, pal('Y'));
        int all = total(), got = all - left();
        DrawText(TextFormat("%d / %d", got, all), 14, 38, 10, (Color){ 240, 220, 180, 255 });
        Rectangle bar = { 70, 38, 180, 10 };
        DrawRectangleRec(bar, (Color){ 60, 38, 24, 255 });
        DrawRectangle(bar.x, bar.y, bar.width * got / all, bar.height, pal('y'));
        DrawRectangleLinesEx(bar, 1, (Color){ 40, 26, 16, 255 });
        const char *mv = TextFormat("MOVES %d", s.moves), *par = TextFormat("PAR %d", PAR);
        DrawText(mv, GetScreenWidth() - 14 - MeasureText(mv, 20), 12, 20, RAYWHITE);
        DrawText(par, GetScreenWidth() - 14 - MeasureText(par, 10), 38, 10, (Color){ 240, 220, 180, 255 });

        // Bottom bar: keys
        DrawRectangle(0, GetScreenHeight() - BOTTOM, GetScreenWidth(), BOTTOM, (Color){ 60, 38, 24, 255 });
        const char *keys = "ARROWS / WASD  slide     Z  undo     R  restart";
        DrawText(keys, (GetScreenWidth() - MeasureText(keys, 10)) / 2, GetScreenHeight() - BOTTOM + 11, 10, (Color){ 240, 220, 180, 255 });

        // Win panel, sliding in
        if (won) {
            float k = fminf(1, winT * 3);
            DrawRectangle(0, TOP, GetScreenWidth(), N * TILE, Fade(BLACK, 0.35f * k));
            Rectangle p = { GetScreenWidth() / 2 - 150, TOP + N * TILE / 2 - 60 - (1 - k) * 40, 300, 120 };
            DrawRectangleRec(p, Fade((Color){ 92, 60, 36, 255 }, k));
            DrawRectangleLinesEx(p, 4, Fade((Color){ 60, 38, 24, 255 }, k));
            const char *a = "FIELD HARVESTED!";
            const char *b = s.moves <= PAR ? TextFormat("%d moves, par %d. Perfect.", s.moves, PAR)
                                           : TextFormat("%d moves, par %d.", s.moves, PAR);
            const char *c = "R to play again";
            DrawText(a, p.x + (p.width - MeasureText(a, 20)) / 2, p.y + 22, 20, Fade(pal('Y'), k));
            DrawText(b, p.x + (p.width - MeasureText(b, 10)) / 2, p.y + 60, 10, Fade(RAYWHITE, k));
            DrawText(c, p.x + (p.width - MeasureText(c, 10)) / 2, p.y + 84, 10, Fade((Color){ 240, 220, 180, 255 }, k));
        }
        EndDrawing();
    }

    UnloadShader(wheatSh);
    UnloadShader(farmerSh);
    UnloadTexture(wheat);
    UnloadTexture(farmer);
    for (int k = 0; k < 3; k++)
        for (int v = 0; v < 3; v++) UnloadTexture(tiles[k][v]);
    CloseWindow();
    return 0;
}
