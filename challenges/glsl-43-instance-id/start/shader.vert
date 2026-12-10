#version 330

in vec3 vertexPosition;
uniform mat4 matView;        // raylib sets these two for instanced draws
uniform mat4 matProjection;

void main() {
    vec3 p = vertexPosition;
    
    gl_Position = matProjection * matView * vec4(p, 1.0);
}
