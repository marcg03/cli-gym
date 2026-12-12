#version 100

in vec3 vertexPosition;
uniform mat4 mvp;
out vec4 fragColor;

void main() {
    fragColor = vec4(vertexPosition.xy / 256.0, 0.0, 1.0);
    gl_Position = mvp * vec4(vertexPosition, 1.0);
}
