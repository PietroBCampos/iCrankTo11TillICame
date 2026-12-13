event_inherited();

//wheres the player
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);

//you moving? how far is the player?
is_moving = true;
x += lengthdir_x(move_speed, _dir);
y += lengthdir_y(move_speed, _dir);

if (abs(dcos(_dir)) > 0.25) facing_sign = (dcos(_dir) >= 0) ? 1 : -1;