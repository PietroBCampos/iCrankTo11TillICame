logo_sprite = sLogo;
logo_scale = 1280 / 3840;
logo_anim = 0.0;
logo_speed = 0.5;
logo_done = false;
shake_timer = 0.0;

logo_jingle = audio_play_sound(snd_tiltbeat_jingle, 10, false);
audio_sound_gain(logo_jingle, 1.1, 0);