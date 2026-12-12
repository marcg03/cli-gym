cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
in vec2 fragTexCoord;
uniform sampler2D texture0;
out vec4 finalColor;

void main() {
    finalColor = texture(texture0, floor(fragTexCoord * 16.0) / 16.0);
}
EOF
