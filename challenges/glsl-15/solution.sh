cat > shader.frag <<'EOF'
#version 100

precision mediump float;

void main() {
    gl_FragColor = vec4(1.0, 0.5, 0.0, 1.0);
}
EOF
