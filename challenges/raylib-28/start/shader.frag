#version 330

in vec4 fragColor;
uniform float time;
out vec4 finalColor;

void main() {
    finalColor = vec4(fragColor.rgb * (0.5 + 0.5 * sin(time * 3.0)), 1.0);
}
