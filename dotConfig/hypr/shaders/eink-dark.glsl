#version 320 es
precision mediump float;

in vec2 v_texcoord;
uniform sampler2D tex;
layout(location = 0) out vec4 fragColor;

void main() {
    vec4 src = texture(tex, v_texcoord);

    float gray = dot(src.rgb, vec3(0.2126, 0.7152, 0.0722));
    float tone = smoothstep(0.12, 0.88, gray);

    vec3 ink    = vec3(16.0, 8.0, 20.0) / 255.0;     // #100814
    vec3 purple = vec3(100.0, 82.0, 106.0) / 255.0;  // #64526A
    vec3 paper  = vec3(210.0, 201.0, 211.0) / 255.0; // #D2C9D3

    vec3 color = mix(ink, purple, smoothstep(0.0, 0.5, tone));
    color = mix(color, paper, smoothstep(0.5, 1.0, tone));

    fragColor = vec4(color, src.a);
}
