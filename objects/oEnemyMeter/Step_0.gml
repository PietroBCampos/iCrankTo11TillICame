event_inherited();

//delta time
var _dt = delta_time / 1000000;

//wheres the player
var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);

//you moving? how far is the player?
is_moving = (_dist > 200);
if (is_moving) {
    x += lengthdir_x(move_speed, _dir);
    y += lengthdir_y(move_speed, _dir);
}

//whip timer
whip_cd -= _dt;

// close enuff, whip whippity whip
if (_dist <= 230 && whip_cd <= 0) {
    attack_anim = 1.0;
    whip_cd = 2.4;
}

//turn
if (abs(dcos(_dir)) > 0.1) facing_sign = (dcos(_dir) >= 0) ? 1 : -1;