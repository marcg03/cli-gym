sed -i 's/finalColor = .*/finalColor = vec4(mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 1.0, 0.0), uv.x), 1.0);/' shader.frag
