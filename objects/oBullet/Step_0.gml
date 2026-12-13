//decrease life and destroy after its done (or leaves the room)
life--;
if (life <= 0 || x < -64 || x > room_width + 64 || y < -64 || y > room_height + 64) {
    instance_destroy();
    exit;
}

//deal damage to enemy
var _hit = collision_line(xprevious, yprevious, x, y, oEnemyParent, false, true);
if (_hit != noone) {
    _hit.hp -= damage;
    _hit.hit_flash = 6;
    if (variable_instance_exists(_hit, "hit_squash")) {
        _hit.hit_squash = 0.35;
    }
    _hit.kb_x = lengthdir_x(is_crit ? 9 : 4.5, direction);
    _hit.kb_y = lengthdir_y(is_crit ? 9 : 4.5, direction);
	//feeds dial
    dial_add(is_crit ? 0.25 : 0.12);
    instance_destroy();
}