//shader post-draw
if (shader_is_compiled(shd_neon_glow) && surface_exists(application_surface)) {
    shader_set(shd_neon_glow);
    shader_set_uniform_f(shader_get_uniform(shd_neon_glow, "u_glow_strength"), 0.45);
    shader_set_uniform_f_array(shader_get_uniform(shd_neon_glow, "u_glow_color"), [0.85, 0.45, 1.0, 1.0]);
    draw_surface(application_surface, 0, 0);
    shader_reset();
}