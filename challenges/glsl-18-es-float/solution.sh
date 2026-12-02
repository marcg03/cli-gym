cat > shader.frag <<'EOF'
#version 100

precision mediump float;
uniform vec2 resolution;

void main() {
    float strength = 1.0;
    gl_FragColor = vec4(strength * gl_FragCoord.x / resolution.x, 0.0, 0.0, 1.0);
}
EOF
