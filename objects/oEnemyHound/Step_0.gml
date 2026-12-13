event_inherited();

//delta time
var _dt = delta_time / 1000000;

//wheres the player
var _dist = point_distance(x, y, oPlayer.x, oPlayer.y);
var _dir = point_direction(x, y, oPlayer.x, oPlayer.y);

//you moving? how far is the player?
is_moving = true;
x += lengthdir_x(move_speed, _dir);
y += lengthdir_y(move_speed, _dir);

//oh, im here, attack
if (_dist < 90 && attack_anim <= 0 && !hit_pending) {
	attack_anim = 1.0;
	hit_delay = 0.12;
	hit_pending = true;
}
if (hit_pending) {
	hit_delay -= _dt;
	if (hit_delay <= 0) {
		hit_pending = false;
		if (point_distance(x, y, oPlayer.x, oPlayer.y) < 100) {
			with (oPlayer) {
				player_take_damage(other.contact_damage, other.x, other.y, other.contact_kb);
			}
		}
	}
}

//turn
if (abs(dcos(_dir)) > 0.1) {
    facing_sign = (dcos(_dir) >= 0) ? -1 : 1;
}