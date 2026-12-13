//knock knock the draw even called they want their dial back (and blowout)
var _d = global.dial;
var _is_blowout = (global.is_blowout);

//they're (boiling) my flesh! (sets boiling shader rate)
var _boil_fps = _is_blowout ? 7.5 : 6.0;
var _boil_strength = _is_blowout ? 1.35 : 1.0;

//hi my name is bob (jokes aside, this sets the bobbing floating animation and stores previous psitins)
var _bob_y = sin(anim_time) * 0.8;
var _draw_x = x;
var _draw_y = y + _bob_y;

var _blink = (invuln_timer > 0) && ((floor(invuln_timer * 24) mod 2) == 0);
var _dmg_col = (hurt_flash > 0) ? c_red : (_blink ? c_silver : c_white);

//Honey?! Where's my Guitar?
var _spr_guitar = sGuitar;
//yeah save that filter
var _prev_filter = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

//AHHHHHH TEHY'RE BOILING MY FLESHHH!! IT  HYURTSSS!!
var _boil_on = shader_set_boiling(sprite_index, image_index, _boil_fps, _boil_strength, 1.0, 1.0, 64.0, 64.0);

//draws jax
draw_sprite_ext(
	sprite_index,
	image_index,
	_draw_x,
	_draw_y,
	player_scale * facing_sign * sq_x,
	player_scale * sq_y,
	0,
	_dmg_col,
	1.0
);

//LUCKY MOTHER FUCCKEERRR
if (_boil_on) shader_reset();
//oh it stopped boiling...

//are we blown?
if (_is_blowout) {
	var _shd_blowout = shd_overdrive_flash;
//you know who else's underscore pulse equals dot 35 plus dot 25 times the sin of current time times 0,02?
	var _pulse = 0.35 + (0.25 * sin(current_time * 0.02));
//MY MOMMMMMMS

//LET IT R̶I̶D̶E̶ blow
	shader_set(_shd_blowout);
//shader bullshit (thank you John Kessenich (shader man))
	var _u_time = shader_get_uniform(_shd_blowout, "u_time");
	if (_u_time != -1) shader_set_uniform_f(_u_time, current_time * 0.001);
	var _u_intensity = shader_get_uniform(_shd_blowout, "u_intensity");
	if (_u_intensity != -1) shader_set_uniform_f(_u_intensity, _pulse);

//draw with blowing
	draw_sprite_ext(
		sprite_index,
		image_index,
		_draw_x,
		_draw_y,
		player_scale * facing_sign * sq_x,
		player_scale * sq_y,
		0,
		_dmg_col,
		1.0
	);
	shader_reset();
}

//yum guitar
var _gy_scale = (facing_sign == -1) ? -guitar_scale : guitar_scale;
draw_sprite_ext(
	_spr_guitar,
	0,
	_draw_x + (facing_sign * 6),
	_draw_y + 6,
	guitar_scale,
	_gy_scale,
	guitar_angle,
	c_white,
	1.0
);

// *sick guitar riff* (cyan glow)
if (riff_flash_alpha > 0) {
	gpu_set_blendmode(bm_add);
	draw_sprite_ext(
		sprite_index,
		image_index,
		_draw_x,
		_draw_y,
		player_scale * facing_sign * sq_x,
		player_scale * sq_y,
		0,
		make_color_rgb(0, 225, 255),
		riff_flash_alpha * 0.45
	);
	gpu_set_blendmode(bm_normal);
}
//restore that filter bruv
gpu_set_texfilter(_prev_filter);