cat > shader.frag <<'EOF'
#version 100

precision mediump float;
uniform vec2 resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    float levels[3];
    levels[0] = 0.2;
    levels[1] = 0.5;
    levels[2] = 0.8;
    gl_FragColor = vec4(levels[int(uv.x * 3.0)], 0.0, 0.0, 1.0);
}
EOF
