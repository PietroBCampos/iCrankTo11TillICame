//hit animation
if (hit_flash > 0) hit_flash--;
if (hit_squash > 0) hit_squash = max(0, hit_squash - 0.07);
flap_phase += 0.08;

var _facing = 1;

//follow player
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);
x += lengthdir_x(move_spd, _dir);
y += lengthdir_y(move_spd, _dir);
if (abs(dcos(_dir)) > 0.1) {
    _facing = (dcos(_dir) >= 0) ? 1 : -1;
}

x += kb_x;
y += kb_y;
kb_x *= 0.8;
kb_y *= 0.8;

//change direction depending on where the player is at
image_xscale = enemy_scale * _facing;
image_yscale = enemy_scale;
image_angle = 0;

//feeds dial and DIES!!!
if (hp <= 0) {
    dial_add(0.45);
    instance_destroy();
}