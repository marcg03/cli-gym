# raylib

## unload-order (medium)
In what order do you free raylib resources at the end of a program?
---
Every `Load*` has its `Unload*` (`UnloadTexture`, `UnloadShader`,
`UnloadModel`, `UnloadRenderTexture`, `UnloadSound`, `UnloadFont`...).
GPU resources need the OpenGL context: unload them before `CloseWindow()`.
Audio ones before `CloseAudioDevice()`.

## memfree (medium)
Which raylib results do you free with `MemFree`, and which with their own Unload?
---
- `MemFree`: buffers made by `CompressData`, `DecompressData`,
  `EncodeDataBase64`, `DecodeDataBase64`, `ExportImageToMemory`, the
  `Text*Alloc` functions.
- Own unload: `LoadFileData` / `UnloadFileData`, `LoadFileText` /
  `UnloadFileText`, `LoadDirectoryFiles` / `UnloadDirectoryFiles`,
  `LoadCodepoints` / `UnloadCodepoints`.
- Nothing: `TextFormat`, `TextSplit`, `TextToUpper`... (static buffers).

## static-text (medium, react)
Why can `const char *a = TextFormat("%d", 1); const char *b = TextFormat(...); ...` show wrong text?
---
`TextFormat` and the other `Text*` helpers return static buffers that raylib
reuses (`TextFormat` cycles through 4). After a few calls the old pointer
holds new text. Copy what you keep (`TextCopy`, `strcpy`).

## audio-device (medium, react)
`LoadSound` returns a sound, but `PlaySound` is silent. Why?
---
The audio device was never opened: call `InitAudioDevice()` before loading
any `Sound` or `Music`, and `CloseAudioDevice()` at the end (after the
`Unload*` calls). `IsAudioDeviceReady()` checks it.

## sound-music (medium)
`Sound`, `Music`, `Wave`, `AudioStream`: what is each one for?
---
- `Wave`: samples in RAM (CPU), like `Image`. `LoadWave`, `WaveCrop`, `WaveFormat`.
- `Sound`: a whole short clip loaded into the audio buffer: `LoadSound`,
  `PlaySound`. Good for effects.
- `Music`: streamed from a file chunk by chunk: `LoadMusicStream`,
  `PlayMusicStream`, and `UpdateMusicStream(music)` every frame.
- `AudioStream`: raw samples you generate yourself.

## music-update (medium, react)
Music started with `PlayMusicStream` plays a fraction of a second, then stops or stutters. Why?
---
`Music` is streamed: call `UpdateMusicStream(music)` every frame, in the
main loop, so raylib refills its buffers. `Sound` doesn't need it.

## audio-stream (hard)
How do you play samples you generate yourself in raylib?
---
`AudioStream s = LoadAudioStream(sampleRate, sampleSize, channels);
PlayAudioStream(s);` then each frame
`if (IsAudioStreamProcessed(s)) UpdateAudioStream(s, buffer, frameCount);`
Or push mode: `SetAudioStreamCallback(s, callback)`, which raylib calls on
its audio thread to fill the buffer. `UnloadAudioStream(s)` at the end.

## trace-log (medium)
How do you silence raylib's INFO lines, or send its log somewhere else?
---
- `SetTraceLogLevel(LOG_WARNING)` (before `InitWindow` to hide its startup
  lines): levels `LOG_ALL`, `LOG_TRACE`, `LOG_DEBUG`, `LOG_INFO`,
  `LOG_WARNING`, `LOG_ERROR`, `LOG_FATAL`, `LOG_NONE`.
- `SetTraceLogCallback(fn)`, `fn(int logLevel, const char *text, va_list args)`:
  format with `vprintf`/`vsnprintf`.
- `TraceLog(LOG_INFO, "fmt", ...)` logs your own.

## draw-texture-pro (medium)
What are the arguments of `DrawTexturePro`?
---
`DrawTexturePro(texture, source, dest, origin, rotation, tint)`:
- `source`: the part of the texture (negative width or height flips it).
- `dest`: where on screen and how big (scales to fit).
- `origin`: pivot for rotation, relative to `dest`'s top left; `dest.x/y`
  is where the origin lands.
- `rotation`: degrees, clockwise.

## texture-filter (medium)
Pixel art looks blurry when scaled up. What changes it?
---
`SetTextureFilter(texture, TEXTURE_FILTER_POINT)` (nearest neighbor, the
default) keeps hard pixels; `TEXTURE_FILTER_BILINEAR` / `TRILINEAR` smooth.
Trilinear needs mipmaps: `GenTextureMipmaps(&texture)`.
`SetTextureWrap(texture, TEXTURE_WRAP_REPEAT / CLAMP)` sets tiling.

## world-to-screen (medium)
How do you put a 2D label over a 3D object?
---
`Vector2 p = GetWorldToScreen(position, camera);` then draw the text at
`p` after `EndMode3D()`. 2D camera: `GetWorldToScreen2D(position, camera2d)`.
Picking the other way: `GetScreenToWorldRay(mouse, camera)` plus
`GetRayCollisionBox`, `GetRayCollisionMesh`.

## frame-time (medium)
What do `GetFrameTime`, `GetTime` and `SetTargetFPS` give you?
---
- `GetFrameTime()`: seconds the last frame took (float): multiply speeds by it.
- `GetTime()`: seconds since `InitWindow` (double).
- `SetTargetFPS(n)`: `EndDrawing` waits to cap the rate; `GetFPS()` reads it.
- `FLAG_VSYNC_HINT` (before `InitWindow`) syncs to the monitor instead.

## key-pressed (medium)
`IsKeyPressed`, `IsKeyDown`, `IsKeyReleased`, `IsKeyPressedRepeat`, `GetKeyPressed`, `GetCharPressed`: which is which?
---
- `IsKeyDown`: true every frame while held (movement).
- `IsKeyPressed`: true on the one frame it went down (actions).
- `IsKeyReleased`: the frame it went up; `IsKeyUp`: not held.
- `IsKeyPressedRepeat`: also true on the OS key repeats.
- `GetKeyPressed()` / `GetCharPressed()`: queues of key codes / unicode
  characters (text input); call in a loop until 0.

## draw-order (medium)
Where do 2D camera, 3D camera, texture mode and shader mode go inside a frame?
---
`BeginTextureMode` ... `EndTextureMode` before `BeginDrawing` (it draws
elsewhere). Inside `BeginDrawing` ... `EndDrawing`: `ClearBackground`,
then `BeginMode3D` ... `EndMode3D` (the world), `BeginMode2D` ...
`EndMode2D`, then the HUD. Shader and blend modes wrap what they apply to.
Every Begin needs its End.

## rlgl (hard)
What is rlgl, and when do you reach for it?
---
raylib's thin layer over OpenGL 1.1/2.1/3.3/4.3/ES2/ES3 (`#include "rlgl.h"`),
with an old-style immediate API: `rlBegin(RL_TRIANGLES)`, `rlVertex3f`,
`rlColor4ub`, `rlEnd()`, and a matrix stack (`rlPushMatrix`,
`rlTranslatef`, `rlRotatef`, `rlPopMatrix`). Use it for custom geometry,
state (`rlDisableBackfaceCulling`, `rlEnableWireMode`) or raw GL ids
(`texture.id`, `shader.id`).

## blend-mode (medium)
How do you draw with additive blending in raylib?
---
`BeginBlendMode(BLEND_ADDITIVE); ... EndBlendMode();` Modes: `BLEND_ALPHA`
(default), `BLEND_ADDITIVE`, `BLEND_MULTIPLIED`, `BLEND_ADD_COLORS`,
`BLEND_SUBTRACT_COLORS`, `BLEND_ALPHA_PREMULTIPLY`, `BLEND_CUSTOM`
(with `rlSetBlendFactors`).

## scissor (medium)
How do you clip drawing to a rectangle (a scrolling panel)?
---
`BeginScissorMode(x, y, width, height); ... EndScissorMode();` Only pixels
inside that screen rectangle are drawn.

## fade (medium)
How do you get a half transparent version of a color?
---
`Fade(BLUE, 0.5f)` (or `ColorAlpha`): same color, alpha times 0.5. Colors
are `{ r, g, b, a }`, 0-255; alpha 255 is opaque. `ColorFromHSV(h, s, v)`,
`ColorLerp(a, b, t)`, `GetColor(0xRRGGBBAA)` make others.

## hashes (hard)
What do `ComputeMD5`, `ComputeSHA1` and `ComputeSHA256` return?
---
A pointer to a static array of `unsigned int`: 4 (MD5, 16 bytes), 5 (SHA1)
or 8 (SHA256). Print each word with `%08x`; the next call overwrites it.
`ComputeCRC32` returns the number itself.

## automation-record (hard)
How do you record input with raylib's automation events?
---
`AutomationEventList list = LoadAutomationEventList(0);`
`SetAutomationEventList(&list); SetAutomationEventBaseFrame(0);`
`StartAutomationEventRecording();` ... `StopAutomationEventRecording();`
`ExportAutomationEventList(list, "x.rae");` Replay: each frame,
`PlayAutomationEvent` the events whose `.frame` matches your counter.

## camera2d-fields (medium)
What do the four fields of `Camera2D` do?
---
- `target`: the world point the camera looks at.
- `offset`: where on screen that point is drawn (window center to center it).
- `rotation`: degrees, clockwise, around `offset`.
- `zoom`: scale around `offset`; 1 is none, 0 shows nothing.

## shader-both (medium)
How do you load a shader with your own vertex and fragment stages in raylib, and which names must they use?
---
`LoadShader("shader.vert", "shader.frag")` (either may be NULL for the
default). raylib binds attributes by name: `vertexPosition`,
`vertexTexCoord`, `vertexColor`, `vertexNormal`, and sets `mvp`,
`colDiffuse`, `texture0` for you. `LoadShaderFromMemory` takes the source text.

## model-shader (medium)
How do you draw a `Model` with your own shader?
---
Assign it to the material: `model.materials[0].shader = shader;` then
`DrawModel` uses it. `BeginShaderMode` only affects shapes and textures,
not models, which draw with their materials.
