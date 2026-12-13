event_inherited();

//wheres the player
var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);

//you moving? how far is the player?
is_moving = true;
x += lengthdir_x(move_speed, _dir);
y += lengthdir_y(move_speed, _dir);

//oh, im here, attack
if (_dist < 90 && attack_anim <= 0) {
    attack_anim = 1.0;
}

//turn
if (abs(dcos(_dir)) > 0.1) {
    facing_sign = (dcos(_dir) >= 0) ? -1 : 1;
}