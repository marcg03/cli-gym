cat > shader.vert <<'EOF'
#version 330

in vec3 vertexPosition;
in vec2 vertexTexCoord;
in vec4 vertexColor;
uniform mat4 mvp;
uniform float time;
out vec2 fragTexCoord;
out vec4 fragColor;

void main() {
    fragTexCoord = vertexTexCoord;
    fragColor = vertexColor;
    float c = cos(time), s = sin(time);
    mat2 r = mat2(c, s, -s, c);
    vec2 center = vec2(200.0, 150.0);
    vec2 p = r * (vertexPosition.xy - center) + center;
    gl_Position = mvp * vec4(p, vertexPosition.z, 1.0);
}
EOF
