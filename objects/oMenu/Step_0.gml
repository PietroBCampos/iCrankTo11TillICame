//delta time
var _dt = delta_time / 1000000;
var _bps = bgm_bpm / 60;
beat_timer += _dt * _bps;

select_pop = lerp(select_pop, 1.0, 0.22);
shake_timer = max(0, shake_timer - 1);

// look up
var _target_look = (menu_state == "MAIN" && menu_index == 0) ? 1.0 : 0.0;
look_up_blend = lerp(look_up_blend, _target_look, 0.14);

// gamepad setup
var _pad_on = gamepad_is_connected(pad_slot);
var _ax_v = _pad_on ? gamepad_axis_value(pad_slot, gp_axislv) : 0;
var _ax_h = _pad_on ? gamepad_axis_value(pad_slot, gp_axislh) : 0;

var _v_now = 0;
if (_ax_v < -pad_deadzone) _v_now = -1;
else if (_ax_v > pad_deadzone) _v_now = 1;

var _h_now = 0;
if (_ax_h < -pad_deadzone) _h_now = -1;
else if (_ax_h > pad_deadzone) _h_now = 1;

var _pad_up = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padu) || (_v_now == -1 && pad_v_prev != -1));
var _pad_down = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padd) || (_v_now == 1 && pad_v_prev != 1));
var _pad_left = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padl) || (_h_now == -1 && pad_h_prev != -1));
var _pad_right = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padr) || (_h_now == 1 && pad_h_prev != 1));
var _pad_enter = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_face1) || gamepad_button_check_pressed(pad_slot, gp_start));
var _pad_back = _pad_on && gamepad_button_check_pressed(pad_slot, gp_face2);

pad_v_prev = _v_now;
pad_h_prev = _h_now;

//keyboard mouse setup
var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || _pad_up || _pad_left;
var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || _pad_down || _pad_right;
var _left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A")) || _pad_left;
var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D")) || _pad_right;
var _enter = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || _pad_enter;
var _back = keyboard_check_pressed(vk_escape) || mouse_check_button_pressed(mb_right) || _pad_back;

//menu states
if (menu_state == "MAIN") {
    var _gw = display_get_gui_width();
    var _gh = display_get_gui_height();
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    for (var i = 0; i < menu_count; i++) {
        var _p = poster_rects[i];
        var _px = _p[0] * _gw;
        var _py = _p[1] * _gh;
        var _hw = _p[2] * 0.55;
        var _hh = _p[3] * 0.55;
        if (point_in_rectangle(_mx, _my, _px - _hw, _py - _hh, _px + _hw, _py + _hh)) {
            if (menu_index != i) {
                menu_index = i;
                select_pop = 1.16;
            }
            if (mouse_check_button_pressed(mb_left)) {
                _enter = true;
            }
        }
    }

    if (_up) {
        menu_index = (menu_index - 1 + menu_count) mod menu_count;
        select_pop = 1.18;
        shake_timer = 2;
    }
    if (_down) {
        menu_index = (menu_index + 1) mod menu_count;
        select_pop = 1.18;
        shake_timer = 2;
    }

    if (_enter) {
        select_pop = 1.25;
        shake_timer = 5;
        switch (menu_index) {
            case 0:
				audio_stop_sound(menu_bgm);
                room_goto(rm_game);
                break;
            case 1:
                menu_state = "SOUNDTEST";
                menu_index = 0;
                break;
            case 2:
                menu_state = "SETLIST";
                menu_index = 0;
                break;
            case 3:
				game_end();
                break;
        }
    }
} else if (menu_state == "SOUNDTEST") {
    var _set_count = 4;
    if (_up) { menu_index = (menu_index - 1 + _set_count) mod _set_count; select_pop = 1.15; }
    if (_down) { menu_index = (menu_index + 1) mod _set_count; select_pop = 1.15; }
	audio_sound_gain(menu_bgm, music_vol, 0);

    var _delta = (_right ? 0.1 : 0) - (_left ? 0.1 : 0);
    if (_delta != 0) {
        if (menu_index == 0) music_vol = clamp(music_vol + _delta, 0, 1);
        if (menu_index == 1) sfx_vol = clamp(sfx_vol + _delta, 0, 1);
        if (menu_index == 2) screenshake = !screenshake;
        select_pop = 1.15;
    }

    if ((_enter && menu_index == 3) || mouse_check_button_pressed(mb_left) || _back) {
        menu_state = "MAIN";
        menu_index = 1;
        select_pop = 1.15;
    }
} else if (menu_state == "SETLIST") {
    if (_enter || mouse_check_button_pressed(mb_left) || _back) {
        menu_state = "MAIN";
        menu_index = 2;
        select_pop = 1.15;
    }
}