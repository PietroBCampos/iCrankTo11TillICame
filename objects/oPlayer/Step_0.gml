//deltatime
var _dt = delta_time / 1000000;

var _d  = global.dial;

 //timers
if (fire_cooldown > 0) fire_cooldown--;
if (dash_cooldown > 0) dash_cooldown = max(0, dash_cooldown - _dt);
if (riff_flash_alpha > 0) riff_flash_alpha = max(0, riff_flash_alpha - 0.08);
if (riff_squash > 0) riff_squash = max(0, riff_squash - _dt * 5.0);

if (invuln_timer > 0) invuln_timer = max(0, invuln_timer - _dt);
if (hurt_flash > 0) hurt_flash = max(0, hurt_flash - _dt);

//sprites
var _spr_ring = sFXRingWave;
var _spr_arrow = sFXStaffArrow;
var _spr_crescent = sFXCrescentRiff;
var _spr_note = sFXNoteWave;
var _spr_dashfx = sFXDash;

//yum, i too, love blowing =P~
var _triggered_blowout = _d.just_triggered_blowout;
if (_triggered_blowout) {
    audio_play_blowout_pop();
    riff_squash = 0.85;
}

//yes we are currently blowed
var _in_blowout = global.is_blowout || _d.state == "BLOWOUT";

// snoop dog snoop dog (smoke particles)
if (_in_blowout) {
    blowout_emit_timer -= _dt;
    if (blowout_emit_timer <= 0) {
        part_particles_create(
            blowout_ps,
            x + random_range(-10, 10),
            y + random_range(-14, 4),
            blowout_pt_smoke,
            2
        );
        blowout_emit_timer = 0.07;
    }
} else {
    blowout_emit_timer = 0;
}

//we're going overdrive B)
var _wants_overdrive = keyboard_check_pressed(ord("F")) || keyboard_check_pressed(ord("E")) ||
                       (gamepad_is_connected(0) && gamepad_button_check_pressed(0, gp_face3));
if (_wants_overdrive) {
    if (dial_activate_eleven()) {
        riff_flash_alpha = 1.0;
        riff_squash = 0.7;
        spawn_sonic_fx(x, y, _spr_ring, 0, 3.4, 24, [0.15, 0.95, 1.0, 1.0], 1.6);
        spawn_sonic_fx(x, y, _spr_crescent, aim_dir, 2.2, 18, [1.0, 0.25, 1.0, 1.0], 1.5);
    }
}

//me when i walk:
var _h = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _v = keyboard_check(ord("S")) - keyboard_check(ord("W"));

//gamepad support smh
if (gamepad_is_connected(0)) {
    var _gp_h = gamepad_axis_value(0, gp_axislh);
    var _gp_v = gamepad_axis_value(0, gp_axislv);
    if (point_distance(0, 0, _gp_h, _gp_v) > 0.2) {
        _h = _gp_h;
        _v = _gp_v;
    }
}

var _spd = move_speed;
if (global.is_blowout && !is_undefined(_d)) {
    _spd *= _d.blowout_speed_mult;
}

//me when i dash:
if ((keyboard_check_pressed(vk_shift) || mouse_check_button_pressed(mb_right)) && dash_cooldown <= 0 && dash_timer <= 0) {
    dash_timer = 0.14;
    dash_cooldown = 0.80;
    dash_dir = (_h != 0 || _v != 0) ? point_direction(0, 0, _h, _v) : aim_dir;
    riff_squash = 0.55;
	//me when i dash (but cooler):
    if (rhythm_check_beat(115, true)) {
        dial_add(0.4);
        riff_flash_alpha = 0.7;
        spawn_sonic_fx(x, y, _spr_dashfx, aim_dir, 0.8, 14, [0.15, 0.95, 1.0, 1.0], 3);
    }
}

//is yo ass moving?
var _is_moving = (_h != 0 || _v != 0) || (dash_timer > 0);

//dash
if (dash_timer > 0) {
    dash_timer -= _dt;
    x += lengthdir_x(_spd * 2.6, dash_dir);
    y += lengthdir_y(_spd * 2.6, dash_dir);
} else if (_h != 0 || _v != 0) {
    var _move_dir = point_direction(0, 0, _h, _v);
    var _len = min(1, point_distance(0, 0, _h, _v));
    x += lengthdir_x(_spd * _len, _move_dir);
    y += lengthdir_y(_spd * _len, _move_dir);
}

x += kb_vx;
y += kb_vy;
kb_vx *= 0.82;
kb_vy *= 0.82;

//colision
if (place_meeting(x + kb_vx, y, oWall)) {
	var _sx = sign(kb_vx);
	while (!place_meeting(x + _sx, y, oWall) && _sx != 0) {
		x += _sx;
	}
	kb_vx = 0;
}
x += kb_vx;

if (place_meeting(x, y + kb_vy, oWall)) {
	var _sy = sign(kb_vy);
	while (!place_meeting(x, y + _sy, oWall) && _sy != 0) {
		y += _sy;
	}
	kb_vy = 0;
}
y += kb_vy;

//nuh uh, you aint leaving
x = clamp(x, 24, room_width - 24);
y = clamp(y, 24, room_height - 24);
//sniping's a good job, mate
aim_dir = point_direction(x, y, mouse_x, mouse_y);
//yes please read my stick
if (gamepad_is_connected(0)) {
    var _rh = gamepad_axis_value(0, gp_axisrh);
    var _rv = gamepad_axis_value(0, gp_axisrv);
    if (point_distance(0, 0, _rh, _rv) > 0.25) {
        aim_dir = point_direction(0, 0, _rh, _rv);
    }
}

//eu adoro dar o [this joke has been REDACTED due to being very innapropiate (yes its me snoop dog)]
var _cos_aim = dcos(aim_dir);
if (abs(_cos_aim) > 0.12) {
    facing_sign = (_cos_aim >= 0) ? 1 : -1;
}

//"spin me right round, baby, right round" - dead or alive, 1985 except its turning and not spinning
image_angle  = 0;
image_xscale = facing_sign;
image_yscale = 1;
guitar_angle = aim_dir;

//uh hello is this the tier factory?
var _tier = !is_undefined(_d) ? _d.tier : 1;
//yes sir it is the tier factory, here set these
if (_tier != last_tier) {
    last_tier = _tier;
    riff_flash_alpha = 0.5;
    spawn_sonic_fx(x, y, _spr_ring, random(360), 1.45, 13, [0.15, 0.95, 1.0, 1.0], 1.1);
}

//listen to my 9 millimeter go bang
var _fresh_fire_press = mouse_check_button_pressed(mb_left) ||
                        (gamepad_is_connected(0) && gamepad_button_check_pressed(0, gp_shoulderrb));
//listen to my 9 millimeter go bang (but im inpatient)
var _wants_fire = mouse_check_button(mb_left) ||
                  (gamepad_is_connected(0) && gamepad_button_check(0, gp_shoulderrb));

//rahhhhhh bang bang bang
if (_wants_fire && !global.is_blowout && fire_cooldown <= 0) {
    fx_shot_counter++;
    var _is_perfect_riff = _fresh_fire_press && rhythm_check_beat(115, true);
	//wher glow?
    var _muzzle_x = x + lengthdir_x(24, aim_dir);
    var _muzzle_y = y + lengthdir_y(24, aim_dir);

    riff_squash = _is_perfect_riff ? 0.65 : 0.25;

	//i too love riffing *sick guitar riff*
    if (_is_perfect_riff) {
        dial_add(0.35);
        riff_flash_alpha = 1.0;
        sfx_play_pitched(snd_guitar_riff_crit, 0.99, 1.01, 0.9);
        spawn_sonic_fx(_muzzle_x, _muzzle_y, _spr_crescent, aim_dir, 1.55, 15, [1.0, 0.25, 1.0, 1.0], 1.35);
        spawn_sonic_fx(x, y, _spr_ring, random(360), 1.65, 16, [1.0, 0.25, 1.0, 1.0], 1.15);
    } else {
        sfx_play_pitched(snd_shot_clean, 0.98, 1.02, 0.65);
	//teared effects
        if (_tier == 5 || (_tier >= 3 && (fx_shot_counter mod 3 == 0))) {
            spawn_sonic_fx(_muzzle_x, _muzzle_y, _spr_arrow, aim_dir, 1.25, 11, [0.15, 0.95, 1.0, 1.0], 1.15);
        } else if (_tier >= 2 && (fx_shot_counter mod 2 == 0)) {
            spawn_sonic_fx(_muzzle_x, _muzzle_y, _spr_note, aim_dir, 1.15, 10, [0.15, 0.95, 1.0, 1.0], 1.05);
        }
    }

	//yes a rhythmic shot is stronger, makes sense!
    var _dmg_mult = _is_perfect_riff ? 1.75 : 1.0;
	//it costs four hundred thousand dollars to fire this weapon... for twelve seconds.
    var _fire_rate_frames = 15;
	//shooting behaviour switch
    switch (_tier) {
        case 1:
            _fire_rate_frames = 15;
            player_spawn_bullet(aim_dir, base_bullet_spd, base_bullet_dmg * _dmg_mult, _is_perfect_riff, 0.8);
            break;

        case 2:
            _fire_rate_frames = 12;
            player_spawn_bullet(aim_dir - 6, base_bullet_spd * 1.05, base_bullet_dmg * 1.15 * _dmg_mult, _is_perfect_riff, 0.8);
            player_spawn_bullet(aim_dir + 6, base_bullet_spd * 1.05, base_bullet_dmg * 1.15 * _dmg_mult, _is_perfect_riff, 0.8);
            break;

        case 3:
            _fire_rate_frames = 10;
            player_spawn_bullet(aim_dir,      base_bullet_spd * 1.15, base_bullet_dmg * 1.35 * _dmg_mult, _is_perfect_riff, 0.8);
            player_spawn_bullet(aim_dir - 11, base_bullet_spd * 1.10, base_bullet_dmg * 1.20 * _dmg_mult, _is_perfect_riff, 0.8);
            player_spawn_bullet(aim_dir + 11, base_bullet_spd * 1.10, base_bullet_dmg * 1.20 * _dmg_mult, _is_perfect_riff, 0.8);
            break;

        case 4:
            _fire_rate_frames = 8;
            for (var _i = -2; _i <= 2; _i++) {
                player_spawn_bullet(aim_dir + (_i * 9), base_bullet_spd * 1.2, base_bullet_dmg * 1.45 * _dmg_mult, _is_perfect_riff, 0.8);
            }
            break;

        case 5:
            _fire_rate_frames = 6;
            var _jitter = random_range(-4, 4);
            player_spawn_bullet(aim_dir + _jitter,      base_bullet_spd * 1.35, base_bullet_dmg * 1.8 * _dmg_mult, true, 0.8);
            player_spawn_bullet(aim_dir - 14 + _jitter, base_bullet_spd * 1.25, base_bullet_dmg * 1.5 * _dmg_mult, true, 0.8);
            player_spawn_bullet(aim_dir + 14 + _jitter, base_bullet_spd * 1.25, base_bullet_dmg * 1.5 * _dmg_mult, true, 0.8);
            break;
    }
	//yes i also have my cool down (i love knowing prtuguese)
    fire_cooldown = _fire_rate_frames;
}

//move that body!
anim_time += _dt * (_is_moving ? 10.0 : 3.5);
var _target_sq_x = 1.0;
var _target_sq_y = 1.0;

//move that body! (dashing)
if (dash_timer > 0) {
    _target_sq_x = 1.10;
    _target_sq_y = 0.92;
	//move that body! *sick guitar riff*
} else if (riff_squash > 0) {
    _target_sq_x = 1.0 + (riff_squash * 0.09);
    _target_sq_y = 1.0 - (riff_squash * 0.08);
	//the boring 'move that body!'
} else if (_is_moving) {
    var _w = sin(anim_time);
    _target_sq_x = 1.0 + (_w * 0.025);
    _target_sq_y = 1.0 - (_w * 0.025);
	//holy fuck how boring do you get?!
} else {
    var _idle = sin(anim_time);
    _target_sq_x = 1.0 - (_idle * 0.01);
    _target_sq_y = 1.0 + (_idle * 0.01);
}

//smoothing (heh larp)
sq_x = lerp(sq_x, _target_sq_x, 0.22);
sq_y = lerp(sq_y, _target_sq_y, 0.22);