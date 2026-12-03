#version 330

in vec4 fragColor;
in float shade;
out vec4 finalColor;

void main() {
    finalColor = vec4(fragColor.rgb * shade, 1.0);
}
