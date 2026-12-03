cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
in vec2 fragTexCoord;
uniform sampler2D texture0;
out vec4 finalColor;

void main() {
    finalColor = vec4(fragTexCoord, 0.0, 1.0);
}
EOF
