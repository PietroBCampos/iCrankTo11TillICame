//yeah save that filter
var _prev = gpu_get_texfilter();
//yes filter those textures mate
gpu_set_texfilter(true);

//set vars
var _gallop = anim_phase * 1.3;
var _leg_l = sin(_gallop) * 14;
var _leg_r = sin(_gallop + (pi * 0.5)) * 14;
var _body_y = abs(cos(_gallop)) * -3;
var _lunge  =  (attack_anim > 0) ? sin(attack_anim * pi) * 6 : 0;

var _far_col = make_color_rgb(160, 160, 172);

enemy_draw_part(sHoundLegBL, 0,  26,  23, _leg_l, 1, 1, _far_col);
enemy_draw_part(sHoundLegFL, 0, -14,  37, _leg_r, 1, 1, _far_col);
enemy_draw_part(sHoundTail, 0,  36, -16 + _body_y, sin(_gallop * 1.4) * 10, 1, 1, c_white);
enemy_draw_part(sHoundBody, 0, 0, _body_y, 0, 1, 1, c_white);
enemy_draw_part(sHoundHead, 0, -28 - _lunge, -38 + _body_y,  0, 1, 1, c_white);
enemy_draw_part(sHoundLegBR, 0, 30, 19, -_leg_l, 1, 1, c_white);
enemy_draw_part(sHoundLegFR, 0, -10, 31, -_leg_r, 1, 1, c_white);

//restore that filter bruv
gpu_set_texfilter(_prev);