#version 330
// Farmer: breathes when idle, leans into a slide, squashes on landing.
in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec4 vertexColor;
uniform mat4 mvp;
uniform float time;
uniform vec2 dir;      // slide direction, (0,0) when standing
uniform vec2 center;   // feet of the farmer, in pixels
uniform float land;    // 1 right after landing, fades to 0
out vec2 fragTexCoord;
out vec4 fragColor;

void main() {
    vec3 p = vertexPosition;
    float top = 1.0 - vertexTexCoord.y;
    float idle = 1.0 - min(length(dir), 1.0);
    p.y -= top * idle * (1.0 + sin(time * 3.0)) * 1.5;      // breathing
    p.x += top * dir.x * 10.0;                              // lean sideways
    p.y += top * dir.y * 6.0;                               // duck or stretch
    p.y += top * land * 12.0;                               // squash down
    p.x += (p.x - center.x) * land * 0.35;                  // and widen
    fragTexCoord = vertexTexCoord;
    fragColor = vertexColor;
    gl_Position = mvp * vec4(p, 1.0);
}
