# Answer: Spin with a quaternion

```c
model.transform = QuaternionToMatrix(QuaternionFromAxisAngle((Vector3){ 0, 1, 0 }, 90 * DEG2RAD * GetTime()));
```

- A quaternion is an orientation; `QuaternionFromAxisAngle(axis, radians)`
  or `QuaternionFromEuler(pitch, yaw, roll)` make one.
- `QuaternionToMatrix` turns it into the `Matrix` that `model.transform`
  holds; `DrawModel` applies it.
- Combine turns with `QuaternionMultiply`; the axis should be unit length.

**Remember:** `model.transform = QuaternionToMatrix(QuaternionFromAxisAngle(axis, rad))`.
