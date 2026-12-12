#version 100

precision mediump float;
varying vec2 fragTexCoord;
uniform sampler2D texture0;

void main() {
    gl_FragColor = texture(texture0, fragTexCoord);
}
