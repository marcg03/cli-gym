sed -i 's/finalColor = .*/vec2 center = vec2(0.5) + 0.3 * vec2(cos(time), sin(time));\n    finalColor = vec4(vec3(distance(uv, center) < 0.1 ? 1.0 : 0.0), 1.0);/' shader.frag
