//helper script for spawning bullet on player
function player_spawn_bullet(_dir, _spd, _dmg, _is_crit) {
    var _b = instance_create_layer(
        x + lengthdir_x(18, _dir),
        y + lengthdir_y(18, _dir),
        layer,
        oBullet
    );
    _b.direction = _dir;
    _b.image_angle = _dir;
    _b.speed = _spd;
    _b.damage = _dmg;
    _b.is_crit = _is_crit;
    return _b;
}

//helper script for shaking camera
function cam_add_shake(_amount) {
    cam_shake_mag = max(cam_shake_mag, _amount);
};