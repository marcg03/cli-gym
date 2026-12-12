cat > shader.frag <<'EOF'
#version 330

uniform sampler2D texture0;  // one particle per texel
out vec4 finalColor;

const float dt = 1.0 / 30.0;
const vec2 gravity = vec2(0.0, 400.0);

void main() {
    vec4 state = texelFetch(texture0, ivec2(gl_FragCoord.xy), 0);
    vec2 pos = state.rg;
    vec2 vel = state.ba;
    vel += gravity * dt;
    pos += vel * dt;
    if (pos.y > 300.0) { pos.y = 300.0; vel.y = -0.8 * vel.y; }
    if (pos.x < 0.0 || pos.x > 400.0) vel.x = -vel.x;
    finalColor = vec4(pos, vel);
}
EOF
