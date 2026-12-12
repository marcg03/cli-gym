cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    finalColor = vec4(vec3(step(0.5, uv.x)), 1.0);
}
EOF
