cat > shader.frag <<'EOF'
#version 100

#extension GL_OES_standard_derivatives : enable
precision mediump float;
uniform vec2 resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    float d = distance(uv, vec2(0.5)) - 0.3;
    float w = fwidth(d);
    gl_FragColor = vec4(vec3(1.0 - smoothstep(-w, w, d)), 1.0);
}
EOF
