sed -i 's/finalColor = vec4(sky, 1.0);/finalColor = vec4(mix(sky, sunset, t), 1.0);/' shader.frag
