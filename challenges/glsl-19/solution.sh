cat > shader.frag <<'EOF'
#version 100

precision mediump float;
uniform vec2 resolution;

void main() {
    float column = floor(gl_FragCoord.x / resolution.x * 8.0);
    float on = mod(column, 2.0) == 0.0 ? 1.0 : 0.0;
    gl_FragColor = vec4(vec3(on), 1.0);
}
EOF
