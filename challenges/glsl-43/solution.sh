cat > shader.vert <<'EOF'
#version 330

in vec3 vertexPosition;
uniform mat4 matView;        // raylib sets these two for instanced draws
uniform mat4 matProjection;

void main() {
    vec3 p = vertexPosition;
    p.x += 1.5 * float(gl_InstanceID) - 6.75;
    gl_Position = matProjection * matView * vec4(p, 1.0);
}
EOF
