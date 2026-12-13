if (!paused) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _cyan = make_color_rgb(0, 245, 255);
var _pink = make_color_rgb(255, 45, 225);

draw_set_alpha(0.75);
draw_rectangle_color(0, 0, _gw, _gh, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1.0);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _title = (pause_page == "MAIN") ? "PAUSED" : "SOUNDTEST";
draw_text_transformed_color(_gw * 0.5, _gh * 0.22, _title, 2.6, 2.6, -2, _cyan, _cyan, _pink, _pink, 1.0);

if (pause_page == "MAIN") {
	for (var i = 0; i < array_length(main_items); i++) {
		var _sel = (i == pause_index);
		var _by = (_gh * 0.38) + (i * 64);
		var _col = _sel ? _cyan : c_white;
		var _lbl = _sel ? ("> " + main_items[i] + " <") : main_items[i];
		var _sc = _sel ? 1.85 : 1.55;
		draw_text_transformed_color(_gw * 0.5, _by, _lbl, _sc, _sc, 0, _col, _col, _col, _col, 1.0);
	}
} else {
	var _labels = [
		"MUSIC: " + string(round(music_vol * 100)) + "%",
		"SFX: " + string(round(sfx_vol * 100)) + "%",
		"SHAKE: " + (screenshake ? "ON" : "OFF"),
		"BACK"
	];
	for (var i = 0; i < array_length(_labels); i++) {
		var _sel = (i == pause_index);
		var _by = (_gh * 0.38) + (i * 64);
		var _col = _sel ? _pink : c_white;
		var _lbl = _sel ? ("> " + _labels[i] + " <") : _labels[i];
		var _sc = _sel ? 1.7 : 1.45;
		draw_text_transformed_color(_gw * 0.5, _by, _lbl, _sc, _sc, 0, _col, _col, _col, _col, 1.0);
	}
}