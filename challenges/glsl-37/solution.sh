cat > shader.frag <<'EOF'
#version 330

uniform sampler2D texture0;  // the current grid: white = alive
out vec4 finalColor;

// The cell at offset from this fragment's own texel.
float cell(ivec2 offset) {
    ivec2 size = textureSize(texture0, 0);
    ivec2 p = (ivec2(gl_FragCoord.xy) + offset + size) % size;
    return texelFetch(texture0, p, 0).r;
}

void main() {
    float alive = step(0.5, cell(ivec2(0)));
    float n = 0.0;  // live neighbours, of the 8 around
    for (int y = -1; y <= 1; y++)
        for (int x = -1; x <= 1; x++)
            if (x != 0 || y != 0) n += step(0.5, cell(ivec2(x, y)));
    float next = (n == 3.0 || (alive == 1.0 && n == 2.0)) ? 1.0 : 0.0;
    finalColor = vec4(vec3(next), 1.0);
}
EOF
