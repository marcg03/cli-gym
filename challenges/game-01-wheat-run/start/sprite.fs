#version 330
in vec2 fragTexCoord;
in vec4 fragColor;
uniform sampler2D texture0;
out vec4 finalColor;

void main() {
    vec4 c = texture(texture0, fragTexCoord);
    if (c.a < 0.5) discard;
    finalColor = vec4(c.rgb, c.a * fragColor.a);
}
