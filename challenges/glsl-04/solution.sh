sed -i -e 's/^out vec4 finalColor;/uniform float time;\n&/' \
       -e 's/finalColor = .*/finalColor = vec4(abs(sin(time)), 0.0, 0.0, 1.0);/' shader.frag
