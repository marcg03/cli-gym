cat > shader.vert <<'EOF'
#version 100

attribute vec3 vertexPosition;
uniform mat4 mvp;
varying vec4 fragColor;

void main() {
    fragColor = vec4(vertexPosition.xy / 256.0, 0.0, 1.0);
    gl_Position = mvp * vec4(vertexPosition, 1.0);
}
EOF
