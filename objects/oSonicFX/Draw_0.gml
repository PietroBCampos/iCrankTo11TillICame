var _prog  = 1.0 - (life / max(1, life_max));
var _alpha = power(1.0 - _prog, 1.35);
var _scale = lerp(start_scale, end_scale, 1.0 - power(1.0 - _prog, 2.0));

gpu_set_blendmode(bm_add);

//draws the cool shimmering effect and shit 
shader_set(shd_neon_glow);
shader_set_uniform_f(shader_get_uniform(shd_neon_glow, "u_glow_strength"), glow_power * _alpha);
shader_set_uniform_f_array(shader_get_uniform(shd_neon_glow, "u_glow_color"), glow_col);

draw_sprite_ext(sprite_index, 0, x, y, _scale, _scale, image_angle, c_white, _alpha);

shader_reset();

gpu_set_blendmode(bm_normal);