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

## builtins-vertex
What does a vertex shader have to write, and what else can it write?
---
`gl_Position`, a `vec4` in clip space (projection * view * model * vertex).
Optionally `gl_PointSize` for point sprites. In 330 the vertex id is
`gl_VertexID` and the instance `gl_InstanceID`; ES 1.00 has neither.

## raylib-names
Which names does raylib's default shader use, so your own fragment shader fits it?
---
Inputs `fragTexCoord` (vec2) and `fragColor` (vec4, the draw call's tint),
`uniform sampler2D texture0` (the texture or a white pixel), `uniform vec4
colDiffuse`; 330 output `out vec4 finalColor;`. Vertex side: attributes
`vertexPosition`, `vertexTexCoord`, `vertexColor`, uniform `mvp`.

## mvp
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

## vertex-id
What are `gl_VertexID` and `gl_InstanceID`?
---
Vertex shader inputs, both `int`. `gl_VertexID`: the vertex's index (with
indexed drawing, the index value). `gl_InstanceID`: which copy of an
instanced draw, 0 to N - 1 (0 when not instanced). GLSL 330 and ES 300; not
in ES 1.00.

## point-size (medium)
How does a vertex shader set the size of a point, and what must the program enable?
---
Write `gl_PointSize = 8.0;` (pixels) in the vertex shader. In desktop GL it
only counts when `GL_PROGRAM_POINT_SIZE` is enabled (`glEnable`); otherwise
`glPointSize` decides. In GLSL ES it always counts.

## point-coord (medium)
What is `gl_PointCoord`?
---
Fragment shader input, `vec2`: where this fragment lies inside the point
sprite being drawn, 0 to 1 on each axis (origin top left by default). Round
points: `if (length(gl_PointCoord - 0.5) > 0.5) discard;`. Only meaningful
when drawing `GL_POINTS`.

## front-facing
What is `gl_FrontFacing`?
---
Fragment shader input, `bool`: true if the fragment belongs to a front face,
one whose vertices appear counterclockwise on screen (`glFrontFace` can
change that). Back faces only get there when culling is off.

## frag-depth (medium)
What does writing `gl_FragDepth` do, and what does it cost?
---
It replaces the fragment's depth (normally `gl_FragCoord.z`), 0 to 1. If a
shader writes it on any path, it must write it on all, and the GPU can no
longer reject hidden fragments before running the shader (early depth test
off), so it is slower. ES 1.00 needs `EXT_frag_depth` (`gl_FragDepthEXT`).

## clip-distance (hard)
What is `gl_ClipDistance`?
---
A vertex (or geometry) shader output array, `float gl_ClipDistance[]`: one
value per user clip plane; where it is negative, the primitive is clipped.
Each plane must be enabled with `glEnable(GL_CLIP_DISTANCE0 + i)`. Used for
water reflections and section cuts. Not in GLSL ES 1.00 or 3.00.

## primitive-id (hard)
What is `gl_PrimitiveID` in a fragment shader?
---
An `int`: the index of the primitive (triangle) this fragment comes from,
within the current draw call. Fragment shader input since GLSL 1.50; a
geometry shader can also write it. Handy for debug coloring per triangle.

## stages-33 (medium)
Which shader stages does OpenGL 3.3 have?
---
Vertex, geometry (optional, between vertex and fragment: can emit more or
fewer primitives) and fragment. Tessellation control and evaluation came in
4.0, compute in 4.3. raylib's `LoadShader` takes only vertex and fragment.

## types
What are GLSL 330's scalar, vector and matrix types?
---
- Scalars: `bool`, `int`, `uint`, `float` (`double` needs 4.0).
- Vectors of 2 to 4: `vec`, `ivec`, `uvec`, `bvec` (`vec3`, `ivec2`...).
- Matrices of floats: `mat2` `mat3` `mat4`, and `matCxR` (`mat2x3`: 2
  columns, 3 rows).
- Opaque: `sampler2D`, `samplerCube`, `sampler2DArray`, `isampler2D`,
  `usampler2D`, `sampler2DShadow`...

## constructors
What do `vec3(1.0)`, `vec4(v.xyz, 1.0)`, `vec2(v4)` and `mat3(1.0)` give?
---
- `vec3(1.0)`: one scalar fills every component, (1, 1, 1).
- `vec4(v.xyz, 1.0)`: arguments are consumed in order, any mix of sizes,
  as long as the count matches exactly.
- `vec2(v4)`: a bigger vector is truncated to its first components.
- `mat3(1.0)`: a scalar fills the diagonal, so this is the identity.
  `mat3(m4)` takes the upper left 3x3.

## swizzle-sets
Which swizzle letters exist, and what are the rules?
---
Three sets of names for the same components: `xyzw` (positions), `rgba`
(colors), `stpq` (texture coordinates). Don't mix sets in one swizzle
(`v.xg` is an error). Reading may repeat (`v.xxx`); a swizzle you assign to
may not (`v.xx = ...` is an error).

## matrix-index (medium)
How do you index a GLSL matrix, and in which order do constructors fill it?
---
Column-major: `m[i]` is column i (a vector), `m[i][j]` is row j of column
i. Constructors fill column by column: `mat2(a, b, c, d)` has first column
(a, b). `m * v` treats v as a column vector; `v * m` is the same as
`transpose(m) * v`.

## component-wise (medium)
Which operators work component by component, and which do linear algebra?
---
`+ - * /` on two vectors, and on a vector and a scalar: per component. `m *
v` and `m * m`: matrix product. Per-component product of matrices:
`matrixCompMult(a, b)`. Dot product: `dot(a, b)`, never `*`.

## interpolation (medium)
What do `smooth`, `flat` and `noperspective` do on a vertex output?
---
How the value is spread across the triangle for the fragment shader:
`smooth` (default): perspective-correct interpolation. `noperspective`:
linear in screen space. `flat`: no interpolation, every fragment gets the
value of the provoking (last) vertex. Integer outputs must be `flat`.
`centroid` samples inside the triangle under MSAA. ES 1.00 has none of these.

## param-qualifiers (medium)
How do function parameters work in GLSL?
---
Passed by value, with a direction: `in` (default, a copy), `out` (written
back to the caller's variable at return), `inout` (both). No pointers or
references, no recursion. Functions must be declared before use
(a prototype is enough); overloading by parameter types is allowed.

## layout-330 (medium)
Which `layout` qualifiers does GLSL 330 accept?
---
- `layout(location = n) in` on vertex inputs, `layout(location = n) out`
  on fragment outputs (and `index = 1` for dual-source blending).
- `layout(std140)`, `shared`, `packed`, `row_major` on uniform blocks.
- `layout(origin_upper_left, pixel_center_integer) in vec4 gl_FragCoord;`
- Geometry shaders: `layout(triangles) in;`, `layout(triangle_strip,
  max_vertices = 3) out;`.
Locations on uniforms or between stages need 4.x (or extensions).

## interface-blocks (hard)
What is an interface block between stages?
---
Grouped `in`/`out` variables: `out VS_OUT { vec2 uv; vec3 normal; } vs_out;`
in the vertex shader and `in VS_OUT { vec2 uv; vec3 normal; } fs_in;` in
the fragment shader. They match by block name (VS_OUT), not instance name.
GLSL 1.50+ for in/out blocks; uniform blocks since 1.40.

## structs-arrays (medium)
How do structs and arrays work in GLSL 330, including as uniforms?
---
`struct Light { vec3 pos; vec3 color; };` then `uniform Light light;` or
`uniform Light lights[4];`. Set from the program by full name:
`"light.color"`, `"lights[2].pos"`. Arrays are one-dimensional in 330
(arrays of arrays need 4.3), have a `.length()` method, and can be
initialized: `float w[3] = float[3](0.2, 0.5, 0.8);`.

## uniform-init (medium)
Can a uniform have a default value?
---
In desktop GLSL 1.20 and later, yes: `uniform float speed = 1.0;` The value
holds until the program sets another. GLSL ES does not allow it: uniforms
start at 0. Constants: `const float PI = 3.14159265;` (no built-in PI).

## preprocessor (medium)
What does the GLSL preprocessor offer?
---
Like C's: `#define`, `#undef`, `#if`, `#ifdef`, `#ifndef`, `#else`,
`#elif`, `#endif`, `#error`, `#line`, `#pragma`. GLSL extras:
`#version` (first line), `#extension name : enable|require`, and the
macros `__VERSION__`, `GL_ES` (only in ES), `__LINE__`, `__FILE__`. No
`#include` (load and paste the text on the CPU).

## control-flow (medium)
Which control flow does GLSL 330 have?
---
`if`/`else`, `for`, `while`, `do`-`while`, `switch` (on integers, with
`case`, `default`, `break`), `break`, `continue`, `return`, and `discard`
(fragment shader only). The ternary `?:` too. No `goto`. Loops may be
dynamic in 330; ES 1.00 restricts them to constant bounds.

## builtins-common (medium)
Which common math built-ins does GLSL have?
---
`abs sign floor ceil fract round trunc mod min max clamp mix step
smoothstep`; exponential: `pow exp log exp2 log2 sqrt inversesqrt`; trig
(radians): `sin cos tan asin acos atan`, `radians()` and `degrees()`
convert. All work per component on vectors.

## builtins-geometric (medium)
Which geometric built-ins does GLSL have?
---
`length(v)`, `distance(a, b)`, `dot(a, b)`, `cross(a, b)` (vec3 only),
`normalize(v)`, `reflect(I, N)` (N normalized), `refract(I, N, eta)` (eta
= ratio of indices, e.g. 1.0/1.33), `faceforward(N, I, Nref)`.

## builtins-matrix (medium)
Which matrix built-ins does GLSL 330 have?
---
`transpose(m)`, `inverse(m)` (slow: do it on the CPU when you can),
`determinant(m)`, `outerProduct(c, r)`, `matrixCompMult(a, b)`. ES 1.00
has only `matrixCompMult`.

## vector-relational (medium)
How do you compare two vectors component by component?
---
`lessThan(a, b)`, `lessThanEqual`, `greaterThan`, `greaterThanEqual`,
`equal`, `notEqual` each return a `bvec`. Reduce it with `any(b)`, `all(b)`,
`not(b)`. `a == b` on vectors gives one `bool`: all components equal.
`mix(a, b, bvec)` picks per component.

## atan-mod (medium, react)
Two gotchas: `atan(x, y)` gives wrong angles, and `mod(-1.0, 3.0)` is 2.0, not -1.0. Why?
---
- Two-argument `atan` is `atan(y, x)`, y first, like C's `atan2`; range
  -PI to PI.
- `mod(x, y)` is `x - y * floor(x / y)`: the result takes y's sign. The
  integer `%` (330) is undefined for negative operands.

## texture-functions (medium)
Which texture lookup functions does GLSL 330 have, and what does each add?
---
- `texture(s, uv)`: filtered lookup (mipmap chosen automatically).
- `textureLod(s, uv, lod)`: a fixed mipmap level.
- `textureOffset(s, uv, ivec2)`: offset in texels (constant).
- `texelFetch(s, ivec2, lod)`: exact texel, no filtering.
- `textureSize(s, lod)`: size as `ivec2`.
- `textureGrad`, `textureProj` (divides by the last coordinate).
In ES 1.00 only `texture2D`, `texture2DProj`, `textureCube` (and Lod
versions in vertex shaders).

## bit-casts (hard)
How do you reinterpret a float's bits in GLSL 330?
---
`floatBitsToInt(f)`, `floatBitsToUint(f)`, `intBitsToFloat(i)`,
`uintBitsToFloat(u)`: same 32 bits, other type, no conversion. Used for
hashing, packing ids into float textures. Bit counting and packing helpers
(`bitCount`, `packHalf2x16`) need 4.0/4.2.
