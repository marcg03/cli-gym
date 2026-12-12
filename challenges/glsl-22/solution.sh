cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    ivec2 cell = ivec2(gl_FragCoord.xy) / 32;
    finalColor = vec4(vec3((cell.x ^ cell.y) & 1), 1.0);
}
EOF
