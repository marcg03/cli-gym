#version 330
// Wheat: the top of each sprite sways in the wind, and a cut stalk sinks
// into the ground. Per-tile values come in the vertex color:
// r = how far it is cut (0 standing, 1 gone), g = random phase.
in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec4 vertexColor;
uniform mat4 mvp;
uniform float time;
uniform float size;   // sprite height in pixels
out vec2 fragTexCoord;
out vec4 fragColor;

void main() {
    vec3 p = vertexPosition;
    float top = 1.0 - vertexTexCoord.y;          // 1 at the ears, 0 at the root
    float cut = vertexColor.r;
    float phase = vertexColor.g * 6.2831;
    // A slow gust rolls across the field, on top of a steady breeze.
    float gust = 0.5 + 0.5 * sin(time * 0.8 - p.x * 0.010 + p.y * 0.004);
    float sway = sin(time * 2.4 + p.x * 0.05 + phase) * (1.5 + 6.0 * gust * gust);
    p.x += sway * top * (1.0 - cut);
    p.y += top * cut * size;                     // shrink toward the root
    fragTexCoord = vertexTexCoord;
    fragColor = vec4(1.0, 1.0, 1.0, 1.0 - cut * cut);
    gl_Position = mvp * vec4(p, 1.0);
}
