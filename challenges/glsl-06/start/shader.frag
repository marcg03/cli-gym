#version 330

uniform vec2 resolution;
out vec4 finalColor;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    vec3 stripes = vec3(step(0.5, fract(uv.y * 8.0)), 0.3, 0.6);
    vec3 glow = vec3(1.0, 0.8, 0.2) * (1.2 - 2.0 * distance(uv, vec2(0.5)));
    float t = smoothstep(0.2, 0.8, uv.x);
    finalColor = vec4(stripes, 1.0);
}
