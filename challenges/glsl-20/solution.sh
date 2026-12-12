cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    if (distance(uv, vec2(0.5)) > 0.25) discard;
    finalColor = vec4(1.0, 0.5, 0.0, 1.0);
}
EOF
