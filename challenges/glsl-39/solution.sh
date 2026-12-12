cat > shader.frag <<'EOF'
#version 330

uniform sampler2D texture0;  // temperature in red, 0.0 to 1.0
out vec4 finalColor;

float cell(ivec2 offset) {
    ivec2 size = textureSize(texture0, 0);
    ivec2 p = clamp(ivec2(gl_FragCoord.xy) + offset, ivec2(0), size - 1);
    return texelFetch(texture0, p, 0).r;
}

void main() {
    float c = cell(ivec2(0, 0));
    float l = cell(ivec2(-1, 0)), r = cell(ivec2(1, 0));
    float d = cell(ivec2(0, -1)), u = cell(ivec2(0, 1));
    float next = c + 0.2 * (l + r + d + u - 4.0 * c);
    if (distance(gl_FragCoord.xy, vec2(64.0)) < 6.0) next = 1.0;  // a heater
    finalColor = vec4(next, next * 0.4, 0.0, 1.0);
}
EOF
