var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _sx = (shake_timer > 0) ? random_range(-3, 3) : 0;
var _sy = (shake_timer > 0) ? random_range(-3, 3) : 0;

if (!logo_done) {
    var _alpha = sin(logo_anim * pi);
    var _lx = (_gw * 0.5) + _sx;
    var _ly = (_gh * 0.5) + _sy;

    var _prev = gpu_get_texfilter();
    gpu_set_texfilter(true);

    draw_set_alpha(_alpha);
    draw_sprite_ext(logo_sprite, 0, _lx, _ly, logo_scale, logo_scale, 0, c_white, 1.0);
    draw_set_alpha(1.0);

    gpu_set_texfilter(_prev);
}