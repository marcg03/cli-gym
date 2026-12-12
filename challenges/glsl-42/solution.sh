cat > shader.vert <<'EOF'
#version 330

in vec3 vertexPosition;
uniform mat4 mvp;
out vec4 fragColor;

const vec3 corners[4] = vec3[4](vec3(1.0, 0.0, 0.0), vec3(0.0, 1.0, 0.0),
                                vec3(0.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0));

void main() {
    fragColor = vec4(corners[gl_VertexID % 4], 1.0);
    gl_Position = mvp * vec4(vertexPosition, 1.0);
}
EOF
