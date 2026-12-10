varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_time;
uniform float u_intensity;
uniform vec2 u_texel_size;

void main() {
    vec2 uv = v_vTexcoord;

    float wave = sin(uv.y * 90.0 + u_time * 18.0) * 0.0015 * u_intensity;
    uv.x += wave;

    float split = (1.0 + u_intensity * 4.5) * u_texel_size.x;
    float r = texture2D(gm_BaseTexture, uv + vec2(split, 0.0)).r;
    float g = texture2D(gm_BaseTexture, uv).g;
    float b = texture2D(gm_BaseTexture, uv - vec2(split, 0.0)).b;
    float a = texture2D(gm_BaseTexture, uv).a;

    vec3 col = vec3(r, g, b);

    float scanline = 0.90 + 0.10 * sin(uv.y * 800.0);
    col *= mix(1.0, scanline, clamp(0.25 + u_intensity * 0.5, 0.0, 0.75));

    gl_FragColor = vec4(col, a) * v_vColour;
}