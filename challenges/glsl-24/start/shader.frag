#version 100

precision mediump float;
uniform vec2 resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    float levels[3] = float[3](0.2, 0.5, 0.8);
    gl_FragColor = vec4(levels[int(uv.x * 3.0)], 0.0, 0.0, 1.0);
}
