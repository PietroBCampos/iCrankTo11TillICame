//yeah save that filter
var _prev = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

//set vars
var _march_y = abs(sin(anim_phase)) * -3;
var _shield_push = (hit_flash > 0) ? 4 : sin(anim_phase) * 1.5;

//draw parts
enemy_draw_part(sShieldHand, 0, -18, 2 + _march_y, sin(anim_phase) * 6, 1, 1);
enemy_draw_part(sShieldBody, 0, 0,  _march_y, cos(anim_phase) * 2,  1, 1);
enemy_draw_part(sShieldWall, 0, 18 + _shield_push, 2 + (_march_y * 0.5), -2, 1, 1);

//restore that filter bruv
gpu_set_texfilter(_prev);