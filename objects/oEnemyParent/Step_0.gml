//delta time
var _dt = delta_time / 1000000;

//timers
if (spawn_grace > 0) {
    spawn_grace = max(0, spawn_grace - _dt);
}
if (hit_flash > 0)  hit_flash--;
if (hit_squash > 0) hit_squash = max(0, hit_squash - 0.07);
if (attack_anim > 0) attack_anim = max(0, attack_anim - _dt * 3.5);

//animate
anim_phase += _dt * (is_moving ? 11.0 : 4.0);

//knockback
x += kb_x;
y += kb_y;
kb_x *= 0.8;
kb_y *= 0.8;

//collision masks
image_xscale = enemy_scale * facing_sign;
image_yscale = enemy_scale;
image_angle  = 0;

//auugh i diedd
if (hp <= 0) {
    dial_add(dial_reward);
    score += round(score_value * global.score_mult);
    instance_destroy();
}