# GLSL 330 and GLSL ES 1.00

## version-lines (medium)
Which `#version` line goes with desktop OpenGL 3.3, WebGL 1 and WebGL 2?
---
- OpenGL 3.3 core: `#version 330` (same as `#version 330 core`).
- WebGL 1 / OpenGL ES 2.0: `#version 100` (or no line at all).
- WebGL 2 / OpenGL ES 3.0: `#version 300 es`.
It must be the very first line; in WebGL 2 not even a blank line or comment
may come before it.

## qualifiers (medium)
How do the vertex input, vertex-to-fragment and fragment output qualifiers differ between GLSL ES 1.00 and 330?
---
- vertex input: ES 1.00 `attribute`; 330 `in`.
- vertex to fragment: ES 1.00 `varying` on both sides; 330 `out`, then `in`.
- fragment output: ES 1.00 `gl_FragColor`; 330 `out vec4 name;`.
- texture lookup: ES 1.00 `texture2D`, `textureCube`; 330 `texture`.

ES 300 (WebGL 2) is like 330.

## precision (medium)
What are the default precisions in GLSL ES?
---
Vertex shaders default to `highp` for `float` and `int`. Fragment shaders
have no default for `float`: declare `precision mediump float;` (or
`highp`) or every float is an error. `highp` in a fragment shader is
optional in ES 1.00: test `#ifdef GL_FRAGMENT_PRECISION_HIGH`. Desktop
330 accepts and ignores precision qualifiers.

## implicit-conversion (medium, react)
`float x = 1;` and `vec2 p = v * 2;` (v a vec2) work in 330 but not in WebGL. Why?
---
GLSL ES (1.00 and 3.00) has no implicit conversions: an `int` is never
turned into a `float`. Write float literals with a dot (`1.0`, `2.0`) or
cast with `float(i)`. Desktop GLSL since 1.20 converts `int` to `float`
implicitly.

## loops-es (hard)
What restricts `for` loops in GLSL ES 1.00 (WebGL 1)?
---
Appendix A: one loop index, initialized to a constant, compared to a
constant expression, changed by a constant (`i++`, `i += 2`), not changed
in the body. So no `i < n` with a uniform `n`: loop to a constant maximum
and `break` when `i >= n`. `while` and `do` may be unsupported. 330 and
ES 300 allow any loop.

## indexing-es (hard)
Which array indexing does GLSL ES 1.00 guarantee?
---
Uniform arrays: any index. Other arrays in fragment shaders, and samplers:
only constant-index-expressions (constants and loop indices), so
`arr[int(uv.x * 3.0)]` may fail on some WebGL 1 drivers. 330 and ES 300
allow dynamic indexing (samplers: only dynamically uniform indices).

## integers-es (medium)
What can integers do in GLSL ES 1.00, compared to 330?
---
ES 1.00: `int` only for counting and indexing (may be only 16 bits of
range in `mediump`); no `uint`, no `%`, no bitwise `& | ^ ~ << >>`
(reserved), no integer textures or attributes. 330 and ES 300: full 32-bit
`int` and `uint`, `%`, bitwise operators, `ivec`/`uvec`, `floatBitsToInt`.

## missing-es (medium)
Which common built-ins are missing in GLSL ES 1.00?
---
`round`, `trunc`, `roundEven`, `isnan`, `isinf`, hyperbolic functions,
`inverse`, `transpose`, `determinant`, `texelFetch`, `textureSize`,
`textureLod` in fragment shaders (extension `EXT_shader_texture_lod`),
`dFdx`/`dFdy`/`fwidth` (extension `GL_OES_standard_derivatives`),
`gl_FragDepth` (`EXT_frag_depth`), non-square matrices, `switch`.

## uniform-blocks (hard)
What is a uniform block, and which GLSL versions have it?
---
`layout(std140) uniform Lights { vec4 color; vec4 pos[4]; };`: a group of
uniforms backed by one buffer (UBO), shared between shaders and updated in
one go. 330 and ES 300 only (WebGL 2). `std140` fixes the memory layout:
`vec3` takes 16 bytes, array elements are padded to 16 bytes.

## layout-location (medium)
What does `layout(location = 0)` do in 330?
---
On a vertex `in`, it fixes the attribute index (no `glBindAttribLocation`
needed); on a fragment `out`, the draw buffer it writes. 330 has it for
inputs and outputs; uniforms need 430 or `ARB_explicit_uniform_location`.
ES 1.00 has no `layout`: the program binds names.

## multiple-outputs (hard)
How does a fragment shader write to several render targets in ES 1.00 and in 330?
---
ES 1.00: `gl_FragData[i]` (with the `WEBGL_draw_buffers` /
`EXT_draw_buffers` extension), instead of `gl_FragColor`. 330 and ES 300:
several `layout(location = i) out vec4 ...;` declarations.

## frag-coord (medium)
Where is the origin of `gl_FragCoord`, and what is in its z and w?
---
Window coordinates in pixels, from the bottom left corner, at pixel
centers (first pixel is (0.5, 0.5)). `z` is the fragment's depth (0 to 1),
`w` is 1/w of clip space. Flip y (`resolution.y - y`) to match top-down
images.

## builtins-vertex (medium)
What does a vertex shader have to write, and what else can it write?
---
`gl_Position`, a `vec4` in clip space (projection * view * model * vertex).
Optionally `gl_PointSize` for point sprites. In 330 the vertex id is
`gl_VertexID` and the instance `gl_InstanceID`; ES 1.00 has neither.

## raylib-names (medium)
Which names does raylib's default shader use, so your own fragment shader fits it?
---
Inputs `fragTexCoord` (vec2) and `fragColor` (vec4, the draw call's tint),
`uniform sampler2D texture0` (the texture or a white pixel), `uniform vec4
colDiffuse`; 330 output `out vec4 finalColor;`. Vertex side: attributes
`vertexPosition`, `vertexTexCoord`, `vertexColor`, uniform `mvp`.

## mvp (medium)
In what order do model, view and projection matrices apply to a vertex?
---
`gl_Position = projection * view * model * vec4(position, 1.0);` read
right to left: model (object to world), view (world to camera), projection
(camera to clip space). raylib premultiplies them into `mvp`.

## clip-space (hard)
What happens to `gl_Position` after the vertex shader?
---
It is in clip space: the GPU clips to -w..w, divides x, y, z by w
(perspective divide, giving normalized device coordinates -1..1), then maps
x, y to the viewport in pixels and z to depth 0..1. w is 1 for orthographic
projections; for perspective it is the distance, so far things shrink.

## vertex-or-fragment (medium)
What should go in the vertex shader rather than the fragment shader?
---
Work that varies smoothly or per vertex: positions (moving, waving,
skinning), per-vertex lighting, values to interpolate. It runs once per
vertex instead of once per pixel. The fragment shader gets everything
through `out`/`in` (`varying`), interpolated across the triangle.
