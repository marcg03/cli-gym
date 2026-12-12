cat > shader.vert <<'EOF'
#version 330

in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec4 vertexColor;
uniform mat4 mvp;
uniform float time;
out vec2 fragTexCoord;
out vec4 fragColor;

void main() {
    fragTexCoord = vertexTexCoord;
    fragColor = vertexColor;
    vec3 p = vertexPosition;
    p.y += 0.3 * sin(3.0 * p.x + 2.0 * time);
    gl_Position = mvp * vec4(p, 1.0);
}
EOF
