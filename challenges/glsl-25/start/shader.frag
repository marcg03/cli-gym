#version 100

precision mediump float;
uniform vec2 resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / resolution;
    gl_FragColor = vec4(round(uv.x * 4.0) / 4.0, 0.0, 0.0, 1.0);
}
