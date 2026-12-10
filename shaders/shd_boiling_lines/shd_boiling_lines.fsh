varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vLocalPos;

uniform float u_time;
uniform float u_fps;
uniform float u_strength;
uniform vec2  u_scale;
uniform vec2  u_noise_size;
uniform vec4  u_uv_rect;

const float PI = 3.14159265359;
const float E  = 2.71828182846;

float hash21(vec2 p) {
    p = fract(p * vec2(127.1, 311.7));
    p += dot(p, p + 34.23);
    return fract(p.x * p.y);
}

float value_noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);

    float a = hash21(i);
    float b = hash21(i + vec2(1.0, 0.0));
    float c = hash21(i + vec2(0.0, 1.0));
    float d = hash21(i + vec2(1.0, 1.0));

    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void main() {
    vec2 uv_span = max(vec2(0.0001), u_uv_rect.zw - u_uv_rect.xy);
    vec2 local_uv = clamp((v_vTexcoord - u_uv_rect.xy) / uv_span, 0.0, 1.0);

    vec2 safe_noise_size = max(vec2(1.0), u_noise_size * max(vec2(0.05), u_scale));
    vec2 noise_uv = v_vLocalPos / safe_noise_size;

    float boil_frame = floor(u_time * max(1.0, u_fps));
    vec2 noise_offset = vec2(boil_frame) * vec2(PI, E);

    float angle = value_noise(noise_uv + noise_offset) * 4.0 * PI;
    vec2 dir = vec2(cos(angle), sin(angle));

    vec2 squiggle_local = clamp(local_uv + dir * (u_strength * 0.005), 0.002, 0.998);
    vec2 final_uv = u_uv_rect.xy + squiggle_local * uv_span;

    gl_FragColor = texture2D(gm_BaseTexture, final_uv) * v_vColour;
}