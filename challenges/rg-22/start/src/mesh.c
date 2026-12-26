void Drop(Mesh m, Mesh *all) {
    UnloadMesh(m);
    UnloadMesh(all[0]);
    UnloadMesh(m2);
}
