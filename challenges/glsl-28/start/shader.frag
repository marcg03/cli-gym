#version 330

uniform vec2 resolution;
in vec2 fragTexCoord;
uniform sampler2D texture0;
uniform float time;
out vec4 finalColor;

void main() {
    finalColor = texture(texture0, fragTexCoord);
}
