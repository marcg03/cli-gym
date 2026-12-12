# Answer: WebGL 1: enable derivatives

```glsl
#version 100
#extension GL_OES_standard_derivatives : enable
```

- `dFdx`, `dFdy` and `fwidth` are an extension in GLSL ES 1.00 ("required
  extension not requested"): turn it on with `#extension name : enable`
  after `#version`. WebGL 1 also needs
  `gl.getExtension('OES_standard_derivatives')` in JavaScript.
- Same pattern for `EXT_shader_texture_lod` (`texture2DLodEXT`) and
  `EXT_frag_depth` (`gl_FragDepthEXT`).
- Built into 330 and ES 300.

**Remember:** WebGL 1 derivatives: `#extension GL_OES_standard_derivatives : enable`.
