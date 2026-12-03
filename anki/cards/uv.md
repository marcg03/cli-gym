# Texture coordinates (UV)

## what
What are UV coordinates?
---
A 2D position in a texture, per vertex: u across, v up or down, usually 0 to
1 over the whole texture whatever its size in pixels. The rasterizer
interpolates them across the triangle, and the fragment shader samples the
texture there.

## normalized (medium)
Why are UVs 0 to 1 instead of pixels, and how do you get a texel's UV?
---
So the same mesh works with any texture resolution. Texel (x, y) of a
w x h texture has its center at `((x + 0.5) / w, (y + 0.5) / h)`; sampling
at the edge (x / w) mixes neighbors under bilinear filtering.

## v-origin (medium, react)
A texture shows upside down. What is the usual cause?
---
OpenGL puts v = 0 at the first row in memory, which it treats as the
bottom; most image files store the top row first. Loaders either flip the
image (`stbi_set_flip_vertically_on_load`) or the UVs use v = 0 at the top
(raylib). Render targets come out bottom row first: flip v (`1.0 - uv.y`)
or use a negative source height.

## interpolation (medium)
How does a UV get from three vertices to every pixel of a triangle?
---
Barycentric interpolation: each pixel's UV is the vertices' UVs weighted by
its barycentric coordinates (how close it is to each corner, weights summing
to 1). GPUs do it for every `out`/`varying`.

## perspective-correct (hard)
Why must UV interpolation be perspective-correct, and how is it done?
---
Interpolating linearly in screen space makes textures on slanted surfaces
swim and bend. The GPU interpolates `uv / w` and `1 / w` linearly and
divides per pixel. GLSL's `noperspective` qualifier turns it off (screen
space effects).

## seams (medium)
Why does a UV-mapped cube have 24 vertices instead of 8?
---
A vertex has one UV. Where the same corner needs different UVs (a seam: the
edge between faces cut apart in the texture), it must be duplicated. Same for
normals at hard edges: a cube needs 4 vertices per face.

## wrap (medium)
What do the wrap modes do with UVs outside 0 to 1?
---
- repeat: use the fractional part (tiling).
- mirrored repeat: every other tile flipped.
- clamp to edge: stretch the border texels.
- clamp to border (desktop GL): a fixed border color.
WebGL 1: repeat only for power-of-two sizes. raylib: `SetTextureWrap`.

## uv2 (medium)
What is a second UV set (texcoords2) for?
---
A second mapping on the same mesh, usually for lightmaps or ambient
occlusion: the first set may tile and overlap, the lightmap set must give
every surface its own unique, non-overlapping spot. raylib: `mesh.texcoords2`.

## atlas (medium)
What is a texture atlas, and what goes wrong at its edges?
---
Many images packed into one texture, each used through its own UV rectangle
(sprite sheets, font glyphs): one texture bind, more batching. Filtering and
mipmaps bleed neighbors in: pad each image with copies of its border texels,
and don't use repeat wrap across sub-images.

## cubemap-equirect (hard)
Cube map versus equirectangular map: how do you sample each?
---
- Cube map: six square faces; sample with a 3D direction,
  `texture(samplerCube, dir)`, no UV math, even detail everywhere.
- Equirectangular: one 2:1 image, longitude on u, latitude on v:
  `uv = (atan(d.x, d.z) / 2PI + 0.5, asin(d.y) / PI + 0.5)`; poles are
  stretched and the u wrap shows a seam with mipmaps.

## derivatives (hard)
What are `dFdx(uv)` and `fwidth(uv)`, and what uses them?
---
How much the value changes to the next pixel across (and `dFdy` down),
computed from neighboring pixels in a 2x2 quad. The GPU uses UV derivatives
to pick the mipmap level; shaders use `fwidth` for anti-aliased edges
(`smoothstep(-w, w, d)`). WebGL 1 needs `GL_OES_standard_derivatives`.
