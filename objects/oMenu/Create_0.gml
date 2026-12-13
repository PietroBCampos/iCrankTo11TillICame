menu_items = ["GIG", "SOUNDTEST", "SETLIST", "UNPLUG"];
menu_index = 0;
menu_count = array_length(menu_items);

menu_state = "MAIN";
sfx_vol = 1.0;
music_vol = 1.0;
screenshake = true;

bgm_bpm = 135;
beat_timer = 0.0;
select_pop = 1.0;
shake_timer = 0.0;

char_scale = 0.19;
guitar_scale = 0.19;
head_ox = 0;
head_oy = -26;
look_up_blend = 1.0;

pad_slot = 0;
pad_deadzone = 0.55;
pad_v_prev = 0;
pad_h_prev = 0;

menu_bgm = audio_play_sound(mus_menubgm, 10, true);
audio_sound_gain(menu_bgm, music_vol, 0);

//poster layut
poster_rects = [
    [0.865, 0.245, 225, 130, -14, -4, 2.5],
    [0.680, 0.415, 215, 115,  32,  8, 1.55],
    [0.865, 0.545, 240, 125, -26, -6, 1.85],
    [0.875, 0.820, 195,  90,   0,  0, 1.65]
];