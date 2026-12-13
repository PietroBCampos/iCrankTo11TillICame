var _pad_on = gamepad_is_connected(pad_slot);
var _ax_v = _pad_on ? gamepad_axis_value(pad_slot, gp_axislv) : 0;
var _ax_h = _pad_on ? gamepad_axis_value(pad_slot, gp_axislh) : 0;

var _v_now = 0;
if (_ax_v < -pad_deadzone) _v_now = -1;
else if (_ax_v > pad_deadzone) _v_now = 1;

var _h_now = 0;
if (_ax_h < -pad_deadzone) _h_now = -1;
else if (_ax_h > pad_deadzone) _h_now = 1;

var _pad_toggle = _pad_on && gamepad_button_check_pressed(pad_slot, gp_start);
var _pad_up = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padu) || (_v_now == -1 && pad_v_prev != -1));
var _pad_down = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padd) || (_v_now == 1 && pad_v_prev != 1));
var _pad_left = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padl) || (_h_now == -1 && pad_h_prev != -1));
var _pad_right = _pad_on && (gamepad_button_check_pressed(pad_slot, gp_padr) || (_h_now == 1 && pad_h_prev != 1));
var _pad_confirm = _pad_on && gamepad_button_check_pressed(pad_slot, gp_face1);
var _pad_back = _pad_on && gamepad_button_check_pressed(pad_slot, gp_face2);

pad_v_prev = _v_now;
pad_h_prev = _h_now;

var _toggle_key = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("P")) || _pad_toggle;

if (!paused) {
	if (_toggle_key) {
		paused = true;
		pause_page = "MAIN";
		pause_index = 0;
		instance_deactivate_all(true);
	}
	exit;
}

if (_toggle_key) {
	if (pause_page == "SOUNDTEST") {
		pause_page = "MAIN";
		pause_index = 2;
	} else {
		paused = false;
		instance_activate_all();
	}
	exit;
}

var _up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || _pad_up;
var _down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || _pad_down;
var _left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A")) || _pad_left;
var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D")) || _pad_right;
var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || _pad_confirm;
var _back = _pad_back || mouse_check_button_pressed(mb_right);

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (pause_page == "MAIN") {
	var _count = array_length(main_items);
	if (_up) pause_index = (pause_index - 1 + _count) mod _count;
	if (_down) pause_index = (pause_index + 1) mod _count;

	for (var i = 0; i < _count; i++) {
		var _by = (_gh * 0.38) + (i * 64);
		if (point_in_rectangle(_mx, _my, (_gw * 0.5) - 180, _by - 24, (_gw * 0.5) + 180, _by + 24)) {
			pause_index = i;
			if (mouse_check_button_pressed(mb_left)) _confirm = true;
		}
	}

	if (_back) {
		paused = false;
		instance_activate_all();
		exit;
	}

	if (_confirm) {
		switch (pause_index) {
			case 0:
				paused = false;
				instance_activate_all();
				break;
			case 1:
				instance_activate_all();
				paused = false;
				room_restart();
				break;
			case 2:
				pause_page = "SOUNDTEST";
				pause_index = 0;
				break;
			case 3:
				instance_activate_all();
				paused = false;
				audio_stop_all();
				room_goto(rm_menu);
				break;
		}
	}
} else if (pause_page == "SOUNDTEST") {
	var _acount = array_length(audio_items);
	if (_up) pause_index = (pause_index - 1 + _acount) mod _acount;
	if (_down) pause_index = (pause_index + 1) mod _acount;

	var _step = (_right ? 0.1 : 0) - (_left ? 0.1 : 0);
	if (_step != 0) {
		if (pause_index == 0) music_vol = clamp(music_vol + _step, 0, 1);
		if (pause_index == 1) sfx_vol = clamp(sfx_vol + _step, 0, 1);
		if (pause_index == 2) screenshake = !screenshake;
	}

	for (var i = 0; i < _acount; i++) {
		var _by = (_gh * 0.38) + (i * 64);
		if (point_in_rectangle(_mx, _my, (_gw * 0.5) - 210, _by - 24, (_gw * 0.5) + 210, _by + 24)) {
			pause_index = i;
			if (mouse_check_button_pressed(mb_left)) {
				if (i == 2) screenshake = !screenshake;
				if (i == 3) _confirm = true;
			}
		}
	}

	if (_back || (_confirm && pause_index == 3)) {
		pause_page = "MAIN";
		pause_index = 2;
	}
}