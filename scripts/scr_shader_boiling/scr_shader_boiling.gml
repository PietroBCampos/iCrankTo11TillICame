//script for shd_boiling_lines setup
function shader_set_boiling(_sprite, _subimg, _fps, _strength, _scale_x, _scale_y, _noise_w, _noise_h) {
    var _uvs = sprite_get_uvs(_sprite, _subimg);

    shader_set(shd_boiling_lines);
    shader_set_uniform_f(shader_get_uniform(shd_boiling_lines, "u_time"), current_time * 0.001);
    shader_set_uniform_f(shader_get_uniform(shd_boiling_lines, "u_fps"), _fps);
    shader_set_uniform_f(shader_get_uniform(shd_boiling_lines, "u_strength"), _strength);
    shader_set_uniform_f_array(shader_get_uniform(shd_boiling_lines, "u_scale"), [_scale_x, _scale_y]);
    shader_set_uniform_f_array(shader_get_uniform(shd_boiling_lines, "u_noise_size"), [_noise_w, _noise_h]);
    shader_set_uniform_f_array(shader_get_uniform(shd_boiling_lines, "u_uv_rect"), [_uvs[0], _uvs[1], _uvs[2], _uvs[3]]);
    return true;
}