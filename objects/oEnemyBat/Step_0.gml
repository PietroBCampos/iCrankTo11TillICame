event_inherited();

//where player?
var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);

//found him, moving to him
is_moving = (_dist > 45);
if (is_moving) {
    x += lengthdir_x(move_speed, _dir);
    y += lengthdir_y(move_speed, _dir);
}
//close enough, bat bat bat
if (_dist < 75 && attack_anim <= 0) attack_anim = 1.0;
if (abs(dcos(_dir)) > 0.1) facing_sign = (dcos(_dir) >= 0) ? 1 : -1;