//helper script for spawning bullet on player
function player_spawn_bullet(_dir, _spd, _dmg, _is_crit, _scale) {
	var _b = instance_create_layer(
		x + lengthdir_x(18, _dir),
		y + lengthdir_y(18, _dir),
		layer,
		oBullet
	);
	_b.direction = _dir;
	_b.image_angle = _dir;
	_b.speed = _spd;
	_b.damage = _dmg;
	_b.is_crit = _is_crit;
	_b.image_xscale = _scale + (_scale * .5556);
	_b.image_yscale = _scale;
	return _b;
}

//helper script for shaking camera
function cam_add_shake(_amount) {
	cam_shake_mag = max(cam_shake_mag, _amount);
};

//helper for enemy drawing
function enemy_draw_part(_spr, _subimg, _ox, _oy, _ang, _extra_sx, _extra_sy, _col = c_white) {
	var _sq_x = 1.0 + (hit_squash * 0.35);
	var _sq_y = 1.0 - (hit_squash * 0.30);

	var _dx = x + (_ox * facing_sign * _sq_x);
	var _dy = y + (_oy * _sq_y);
	var _sx = enemy_scale * facing_sign * _sq_x * _extra_sx;
	var _sy = enemy_scale * _sq_y * _extra_sy;
	var _rot = _ang;

	var _boil_on = shader_set_boiling(_spr, _subimg, boil_fps, boil_strength, 1.0, 1.0, 64.0, 64.0);
	draw_sprite_ext(_spr, _subimg, _dx, _dy, _sx, _sy, _rot, _col, 1.0);
	if (_boil_on) shader_reset();

	if (hit_flash > 0) {
		gpu_set_blendmode(bm_add);
		draw_sprite_ext(_spr, _subimg, _dx, _dy, _sx, _sy, _rot, c_white, (hit_flash / 6.0) * 0.75);
		gpu_set_blendmode(bm_normal);
	}
}

//helper for player damage (IM RUNNING OUT OF TIME BRO)
function player_take_damage(_dmg, _src_x, _src_y, _kb_force) {
	if (invuln_timer > 0 || hp <= 0) return;

	hp = max(0, hp - _dmg);
	invuln_timer = invuln_dur;
	hurt_flash = 0.12;

	var _dir = point_direction(_src_x, _src_y, x, y);
	kb_vx = lengthdir_x(_kb_force, _dir);
	kb_vy = lengthdir_y(_kb_force, _dir);

	if (hp <= 0) {
		room_restart();
	}
}