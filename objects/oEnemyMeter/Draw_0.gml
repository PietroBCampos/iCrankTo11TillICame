//yeah save that filter
var _prev = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

//set vars
var _bob = sin(anim_phase) * 2;
var _head_nod = sin(anim_phase * 0.5) * 4;
var _whip_ang = (attack_anim > 0) ? lerp(35, -65, sin(attack_anim * pi)) : sin(anim_phase) * 10;

//draw body
enemy_draw_part(sMeterBody, 0, 0,  _bob, cos(anim_phase) * 2,  1, 1);
enemy_draw_part(sMeterHead, 0, -4, -46 + _bob, _head_nod, 1, 1);
enemy_draw_part(sMeterWhip, 0, -18, 4 + _bob, _whip_ang, 1, 1);
enemy_draw_part(sMeterHand, 0, 18, 2 - _bob,  -sin(anim_phase) * 8, 1, 1);

//restore that filter bruv
gpu_set_texfilter(_prev);