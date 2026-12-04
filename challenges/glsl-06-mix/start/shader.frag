#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    vec3 sky = vec3(0.2, 0.4, 1.0) * uv.y;
    vec3 sunset = vec3(1.0, 0.5, 0.2) * (1.0 - uv.y * 0.5);
    float t = uv.x * uv.x;
    finalColor = vec4(sky, 1.0);
}
