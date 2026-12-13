var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _sx = (shake_timer > 0) ? random_range(-3, 3) : 0;
var _sy = (shake_timer > 0) ? random_range(-3, 3) : 0;

//yeah save that filter
var _prev = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

var _cx = (_gw * 0.175) + _sx;
var _cy = (_gh * 0.520) + _sy;
var _gx = (_gw * 0.180) + _sx;
var _gy = (_gh * 0.405) + _sy;

var _char_img = (menu_state == "MAIN" && menu_index == 0) ? 1 : 0;

shader_set_boiling(sTitleGuitar, 0, 10, 0.25, guitar_scale, guitar_scale, 64, 64);
draw_sprite_ext(sTitleGuitar, 0, _gx, _gy, guitar_scale, guitar_scale, -36, c_white, 1.0);
shader_reset();

shader_set_boiling(sTitleChar, _char_img, 10, 0.2, char_scale, char_scale, 64, 64);
draw_sprite_ext(sTitleChar, _char_img, _cx, _cy, char_scale, char_scale, 0, c_white, 1.0);
shader_reset();

//restore that filter bruv
gpu_set_texfilter(_prev);

var _cyan = make_color_rgb(0, 245, 255);
var _pink = make_color_rgb(255, 45, 225);
var _tape = make_color_rgb(218, 212, 196);

var _posters = [
    [_gw * 0.80, _gh * 0.22, 115, 58, -10, -4, 2.2],
    [_gw * 0.65, _gh * 0.42, 120, 52,  18,  6, 1.45],
    [_gw * 0.81, _gh * 0.56, 125, 56, -14, -5, 1.75],
    [_gw * 0.82, _gh * 0.80, 105, 46,   0,  0, 1.55]
];

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

for (var i = 0; i < menu_count; i++) {
    var _p = _posters[i];
    var _sel = (menu_state == "MAIN" && i == menu_index);
    var _pop = _sel ? select_pop : 1.0;

    var _px = _p[0] + _sx;
    var _py = _p[1] + _sy;
    var _hw = _p[2] * _pop;
    var _hh = _p[3] * _pop;
    var _sk = _p[4] * _pop;
    var _rot = _p[5];
    var _ts = _p[6] * _pop;

    var _x1 = _px - _hw; var _y1 = _py - _hh - _sk;
    var _x2 = _px + _hw; var _y2 = _py - _hh + _sk;
    var _x3 = _px + _hw; var _y3 = _py + _hh + _sk;
    var _x4 = _px - _hw; var _y4 = _py + _hh - _sk;

    var _b = _sel ? 7 : 5;
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_color(_x1 - _b, _y1 - _b, _pink, 1);
    draw_vertex_color(_x2 + _b, _y2 - _b, _pink, 1);
    draw_vertex_color(_x4 - _b, _y4 + _b, _pink, 1);
    draw_vertex_color(_x3 + _b, _y3 + _b, _pink, 1);
    draw_primitive_end();

    var _fill = _sel ? merge_color(_cyan, c_white, 0.3) : _cyan;
    draw_primitive_begin(pr_trianglestrip);
    draw_vertex_color(_x1, _y1, _fill, 1);
    draw_vertex_color(_x2, _y2, _fill, 1);
    draw_vertex_color(_x4, _y4, _fill, 1);
    draw_vertex_color(_x3, _y3, _fill, 1);
    draw_primitive_end();

    draw_rectangle_color(_px - 7, ((_y1 + _y2) * 0.5) - 6, _px + 7, ((_y1 + _y2) * 0.5) + 6, _tape, _tape, _tape, _tape, false);
    draw_rectangle_color(_px - 7, ((_y3 + _y4) * 0.5) - 6, _px + 7, ((_y3 + _y4) * 0.5) + 6, _tape, _tape, _tape, _tape, false);

    var _lbl = _sel ? ("> " + menu_items[i] + " <") : menu_items[i];
    draw_text_transformed_color(_px, _py, _lbl, _ts, _ts, _rot, c_black, c_black, c_black, c_black, 1.0);
}

draw_set_font(fnt_russo);

if (menu_state != "MAIN") {
    draw_rectangle_color(_gw * 0.46, _gh * 0.16, _gw * 0.96, _gh * 0.88, c_black, c_black, c_black, c_black, false);
    draw_rectangle_color(_gw * 0.46, _gh * 0.16, _gw * 0.96, _gh * 0.88, _pink, _cyan, _pink, _cyan, true);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _ox = (_gw * 0.50) + _sx;
    var _oy = (_gh * 0.22) + _sy;

    if (menu_state == "SOUNDTEST") {
        draw_text_transformed_color(_ox, _oy, "SOUNDTEST", 2.0, 2.0, 0, _cyan, _cyan, _pink, _pink, 1);
        var _opts = [
            "MUSIC: " + string(round(music_vol * 100)) + "%",
            "SFX: " + string(round(sfx_vol * 100)) + "%",
            "SHAKE: " + (screenshake ? "ON" : "OFF"),
            "BACK"
        ];
        for (var i = 0; i < array_length(_opts); i++) {
            var _sel = (i == menu_index);
            var _col = _sel ? _cyan : c_ltgray;
            var _lbl = _sel ? ("> " + _opts[i]) : _opts[i];
            draw_text_transformed_color(_ox, _oy + 70 + (i * 48), _lbl, 1.5, 1.5, 0, _col, _col, _col, _col, 1);
        }
    } else if (menu_state == "SETLIST") {
        draw_text_transformed_color(_ox, _oy, "SETLIST", 2.0, 2.0, 0, _cyan, _cyan, _pink, _pink, 1);
        draw_text_transformed_color(_ox, _oy + 70, "> TRACK 01: ALLEYWAY RIOT\n\n[BACK / B]", 1.4, 1.4, 0, c_white, c_white, c_white, c_white, 1);
    }
}