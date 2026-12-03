cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
in vec2 fragTexCoord;
uniform sampler2D texture0;
out vec4 finalColor;

void main() {
    vec2 p = fragTexCoord * 2.0 - 1.0;
    p.y = -p.y;
    if (dot(p, p) > 1.0) discard;
    vec3 n = vec3(p, sqrt(1.0 - dot(p, p)));
    const float PI = 3.14159265;
    vec2 uv = vec2(atan(n.x, n.z) / (2.0 * PI) + 0.5, 0.5 - asin(n.y) / PI);
    finalColor = texture(texture0, uv);
}
EOF
