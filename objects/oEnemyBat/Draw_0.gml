//yeah save that filter
var _prev = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

//set vars
var _bob = sin(anim_phase) * 2;
var _tilt = cos(anim_phase) * 2;
var _swing = (attack_anim > 0) ? lerp(-75, 35, sin(attack_anim * pi)) : sin(anim_phase) * 6;

// hand, body, bat
enemy_draw_part(sBatBody, 0, 0, _bob, _tilt, 1, 1);
enemy_draw_part(sBatHand, 0, -18,  -6 - _bob, -_tilt * 2, 1, 1);
enemy_draw_part(sBatWeapon, 0, 18, -6 + _bob, _swing, 1, 1);

//restore that filter bruv
gpu_set_texfilter(_prev);