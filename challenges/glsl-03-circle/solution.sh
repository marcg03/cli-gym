sed -i 's/finalColor = .*/finalColor = vec4(vec3(distance(uv, vec2(0.5)) < 0.25 ? 1.0 : 0.0), 1.0);/' shader.frag
