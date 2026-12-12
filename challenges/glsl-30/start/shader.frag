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
    vec2 uv = vec2(0.0);
    finalColor = texture(texture0, uv);
}
