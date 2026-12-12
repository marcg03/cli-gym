sed -i 's/finalColor = vec4(stripes, 1.0);/finalColor = vec4(mix(stripes, glow, t), 1.0);/' shader.frag
