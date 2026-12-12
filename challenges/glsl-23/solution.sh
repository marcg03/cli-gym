cat > shader.frag <<'EOF'
#version 330

uniform vec2 resolution;
in vec2 fragTexCoord;
uniform sampler2D texture0;
out vec4 finalColor;

void main() {
    ivec2 texel = ivec2(fragTexCoord * vec2(textureSize(texture0, 0)));
    finalColor = texelFetch(texture0, texel, 0);
}
EOF
