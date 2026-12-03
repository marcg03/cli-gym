# Answer: Turn smoothly with slerp

```c
model.transform = QuaternionToMatrix(QuaternionSlerp(from, to, Clamp(GetTime() / 2, 0, 1)));
```

- `QuaternionSlerp(q1, q2, amount)` turns at a constant speed along the
  shortest arc; 0 gives q1, 1 gives q2. Clamp the amount so it stops.
- `QuaternionNlerp` is a cheaper approximation; lerping Euler angles
  instead wobbles and can gimbal-lock.

**Remember:** `QuaternionSlerp(from, to, Clamp(t, 0, 1))`, then `QuaternionToMatrix`.
