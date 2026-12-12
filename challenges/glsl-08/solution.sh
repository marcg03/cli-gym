cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec4 color = vec4(0.9, 0.5, 0.1, 1.0);
    finalColor = color.bgra;
}
EOF
