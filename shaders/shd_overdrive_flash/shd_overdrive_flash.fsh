varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_flash_amount;
uniform vec4 u_tint_color;

void main() {
    vec4 base_col = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);

    vec3 boosted = mix(base_col.rgb, u_tint_color.rgb * 1.45, clamp(u_flash_amount, 0.0, 1.0));
    gl_FragColor = vec4(boosted, base_col.a);
}