//Honey?! Where's my Dial?
var _d = global.dial;
var _vol = _d.volume;
var _state = _d.state;
var _gh = display_get_gui_height();

// local variable setup
var _cx = 135;
var _cy = _gh - 155;
var _r = 66;
var _ang_start = 220;
var _ang_end = -40;
var _t_vol = clamp((_vol - 1.0) / 10.0, 0.0, 1.0);
var _cur_ang = (_state == "ELEVEN") ? _ang_end : lerp(_ang_start, _ang_end, _t_vol);
var _in_window = dial_can_activate_eleven();
var _is_cyan = (_state == "ELEVEN" || _in_window);

//shaking dial
if (_state == "ELEVEN") {
    _cx += random_range(-2.0, 2.0);
    _cy += random_range(-2.0, 2.0);
} else if (_in_window) {
    _cx += random_range(-0.8, 0.8);
    _cy += random_range(-0.8, 0.8);
}

//dial colors
var _bezel_dark = make_color_rgb(34, 48, 52);
var _bezel_lit = make_color_rgb(56, 76, 82);
var _metal_hi = make_color_rgb(232, 236, 240);
var _metal_mid = make_color_rgb(176, 182, 188);
var _metal_lo = make_color_rgb(138, 144, 150);

//dial shape
var _teeth = 32;
var _tooth_step = 360 / _teeth;
var _r_base = _r + 6;
var _r_tip = _r + 17;

//drawing dial
for (var i = 0; i < _teeth; i++) {
    var _a0 = i * _tooth_step;
    var _a1 = _a0 + (_tooth_step * 0.5);
    var _a2 = (i + 1) * _tooth_step;

    var _x0 = _cx + lengthdir_x(_r_base, _a0);
    var _y0 = _cy + lengthdir_y(_r_base, _a0);
    var _xt = _cx + lengthdir_x(_r_tip,  _a1);
    var _yt = _cy + lengthdir_y(_r_tip,  _a1);
    var _x2 = _cx + lengthdir_x(_r_base, _a2);
    var _y2 = _cy + lengthdir_y(_r_base, _a2);

    var _shade = (sin(degtorad(_a1)) > 0 && cos(degtorad(_a1)) < 0) ? _bezel_lit : _bezel_dark;
    draw_set_color(_shade);
    draw_triangle(_x0, _y0, _xt, _yt, _x2, _y2, false);
    draw_set_color(make_color_rgb(15, 22, 25));
    draw_triangle(_x0, _y0, _xt, _yt, _x2, _y2, true);
}

draw_set_color(_bezel_dark);
draw_circle(_cx, _cy, _r + 7, false);
draw_set_color(make_color_rgb(15, 22, 25));
draw_circle(_cx, _cy, _r + 7, true);

var _fan_segs = 64;
var _hi_ang = 225;

for (var i = 0; i < _fan_segs; i++) {
    var _fa1 = (360 / _fan_segs) * i;
    var _fa2  = (360 / _fan_segs) * (i + 1);
    var _fmid = (_fa1 + _fa2) * 0.5;

    var _diff = abs(angle_difference(_fmid, _hi_ang));
    var _sheen = clamp(1.0 - (_diff / 85.0), 0.0, 1.0);
    var _col_seg = merge_color(merge_color(_metal_lo, _metal_mid, 0.55), _metal_hi, power(_sheen, 1.4));

    if (_state == "BLOWOUT") {
        _col_seg = merge_color(make_color_rgb(75, 80, 86), make_color_rgb(125, 130, 136), _sheen);
    }

    draw_set_color(_col_seg);
    draw_triangle(
        _cx, _cy,
        _cx + lengthdir_x(_r, _fa1), _cy + lengthdir_y(_r, _fa1),
        _cx + lengthdir_x(_r, _fa2), _cy + lengthdir_y(_r, _fa2),
        false
    );
}

draw_set_color(make_color_rgb(20, 28, 32));
draw_circle(_cx, _cy, _r, true);

var _pt_x = _cx + lengthdir_x(_r + 13, _cur_ang);
var _pt_y = _cy + lengthdir_y(_r + 13, _cur_ang);
var _pl_x = _cx + lengthdir_x(_r - 2,  _cur_ang + 7.5);
var _pl_y = _cy + lengthdir_y(_r - 2,  _cur_ang + 7.5);
var _pr_x = _cx + lengthdir_x(_r - 2,  _cur_ang - 7.5);
var _pr_y = _cy + lengthdir_y(_r - 2,  _cur_ang - 7.5);
var _pc_x = _cx + lengthdir_x(4,       _cur_ang);
var _pc_y = _cy + lengthdir_y(4,       _cur_ang);

draw_set_color(c_white);
draw_triangle(_pt_x, _pt_y, _pl_x, _pl_y, _pc_x, _pc_y, false);
draw_triangle(_pt_x, _pt_y, _pr_x, _pr_y, _pc_x, _pc_y, false);

draw_set_color(make_color_rgb(20, 28, 32));
draw_line_width(_pt_x, _pt_y, _pl_x, _pl_y, 2);
draw_line_width(_pt_x, _pt_y, _pr_x, _pr_y, 2);
draw_line_width(_pl_x, _pl_y, _pc_x, _pc_y, 2);
draw_line_width(_pr_x, _pr_y, _pc_x, _pc_y, 2);

draw_set_color(_bezel_dark);
draw_line_width(
    _cx + lengthdir_x(_r + 9, _cur_ang + 5),
    _cy + lengthdir_y(_r + 9, _cur_ang + 5),
    _cx + lengthdir_x(_r + 9, _cur_ang - 5),
    _cy + lengthdir_y(_r + 9, _cur_ang - 5),
    5
);

var _bx1 = 36;
var _by1 = _gh - 52;
var _bw = 460;
var _bh = 24;
var _pad = 4;
var _seg_count = 10;
var _gap = 2;

draw_set_color(make_color_rgb(24, 28, 31));
draw_roundrect(_bx1 - _pad, _by1 - _pad, _bx1 + _bw + _pad, _by1 + _bh + _pad, false);

var _seg_w = (_bw - ((_seg_count - 1) * _gap)) / _seg_count;
var _seg_progress = (_state == "ELEVEN") ? 10.0 : clamp((_vol - 1.0) / 9.9 * 10.0, 0.0, 10.0);

var _c_green = make_color_rgb(10, 225, 10);
var _c_yellow = make_color_rgb(225, 195, 10);
var _c_red = make_color_rgb(230, 15, 15);
var _c_cyan = make_color_rgb(0, 225, 255);
var _c_empty = make_color_rgb(44, 56, 60);

for (var s = 0; s < _seg_count; s++) {
    var _sx1 = _bx1 + s * (_seg_w + _gap);
    var _sx2 = _sx1 + _seg_w;

    draw_set_color(_c_empty);
    draw_rectangle(_sx1, _by1, _sx2, _by1 + _bh, false);

    var _fill = clamp(_seg_progress - s, 0.0, 1.0);
    if (_fill > 0) {
        var _seg_t = s / max(1, _seg_count - 1);
        var _seg_col = (_seg_t < 0.5)
            ? merge_color(_c_green, _c_yellow, _seg_t * 2.0)
            : merge_color(_c_yellow, _c_red, (_seg_t - 0.5) * 2.0);

        if (_is_cyan) {
            _seg_col = _c_cyan;
//blowout color
        } else if (_state == "BLOWOUT") {
            _seg_col = make_color_rgb(110, 45, 45);
        }

        draw_set_color(_seg_col);
        draw_rectangle(_sx1, _by1, _sx1 + (_seg_w * _fill), _by1 + _bh, false);
    }

    draw_set_color(make_color_rgb(20, 24, 27));
    draw_rectangle(_sx1, _by1, _sx2, _by1 + _bh, true);
}

//overdrive colors
if (_is_cyan) {
    var _surge_len = (_state == "ELEVEN") ? 190 : 120;
    var _beam_x1 = _bx1 + _bw + _pad;
    var _beam_x2 = _beam_x1 + _surge_len;
    var _beam_y1 = _by1 + 2;
    var _beam_y2 = _by1 + _bh - 2;

    gpu_set_blendmode(bm_add);
    draw_set_alpha(0.35);
    draw_set_color(_c_cyan);
    draw_rectangle(_beam_x1, _beam_y1 - 4, _beam_x2, _beam_y2 + 4, false);

    draw_set_alpha(0.95);
    draw_rectangle(_beam_x1, _beam_y1, _beam_x2, _beam_y2, false);
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1.0);
}

draw_set_color(c_white);