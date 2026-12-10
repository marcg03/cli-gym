cat > shader.frag <<'EOF'
#version 330

out vec4 finalColor;

void main() {
    finalColor = gl_FrontFacing ? vec4(1.0, 0.0, 0.0, 1.0) : vec4(0.0, 0.0, 1.0, 1.0);
}
EOF
