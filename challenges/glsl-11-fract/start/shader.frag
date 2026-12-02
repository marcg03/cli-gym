#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    finalColor = vec4(0.0, 0.0, 0.0, 1.0);
}
