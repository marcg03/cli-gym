sed -i 's/finalColor = .*/finalColor = vec4(gl_FragCoord.x \/ resolution.x, 0.0, 0.0, 1.0);/' shader.frag
