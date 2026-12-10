var _facing = (image_xscale < 0) ? -1 : 1;
var _flap_s = sin(flap_phase) * 0.018;
var _sx = enemy_scale * _facing * (1.0 + _flap_s + (hit_squash * 0.05));
var _sy = enemy_scale * (1.0 - _flap_s - (hit_squash * 0.04));
var _bob = cos(flap_phase) * 0.7;

var _prev_filter = gpu_get_texfilter();
gpu_set_texfilter(true);

var _boil_on = shader_set_boiling(sprite_index, image_index, 6.0, 0.8, 1.0, 1.0, 96.0, 96.0);

draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y + _bob,
    _sx,
    _sy,
    0,
    (hit_flash > 0) ? c_red : c_white,
    1.0
);

if (_boil_on) shader_reset();
gpu_set_texfilter(_prev_filter);