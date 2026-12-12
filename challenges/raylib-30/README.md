# Answer: Make a model from a mesh

```c
Model model = LoadModelFromMesh(GenMeshCube(2, 1, 1));
...
DrawModel(model, (Vector3){ 0, 0, 0 }, 1, RED);   // position, scale, tint
...
UnloadModel(model);
```

- `GenMesh*` (Cube, Sphere, Plane, Cylinder, Torus, ...) builds a `Mesh` and
  uploads it. `LoadModelFromMesh` wraps it in a `Model` with a default
  material; the model then owns the mesh: `UnloadModel` frees both.
- `LoadModel("file.glb")` loads one from a file (glTF, OBJ, IQM, VOX, M3D).
- `DrawModelEx` adds a rotation axis and angle and a per-axis scale.

**Remember:** `LoadModelFromMesh(GenMeshCube(w, h, l))`; `UnloadModel` frees the mesh too.
