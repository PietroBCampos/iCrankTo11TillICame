varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_glow_strength;
uniform vec4  u_glow_color;

void main() {
    vec4 tex = texture2D(gm_BaseTexture, v_vTexcoord);
    float luma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
    float hot_mask = smoothstep(0.25, 0.85, luma);

    vec3 core = mix(tex.rgb * u_glow_color.rgb, vec3(1.0), hot_mask * 0.45 * clamp(u_glow_strength, 0.0, 1.5));
    vec3 final_rgb = core * (1.0 + u_glow_strength * (0.4 + hot_mask * 0.75));
    float alpha = max(tex.a, luma * 0.85) * v_vColour.a;

    gl_FragColor = vec4(final_rgb, clamp(alpha, 0.0, 1.0));
}