//delta time
var _dt = delta_time / 1000000;

//wave timer and upgrade
wave_timer += _dt;
if (wave_timer >= wave_duration) {
    wave_timer -= wave_duration;
    wave_number++;
    spawn_interval = max(min_interval, spawn_interval * 0.88);
    max_active     = min(32, max_active + 2);
}

//spawn cooldown
spawn_timer -= _dt;
if (spawn_timer > 0) exit;
spawn_timer = spawn_interval;

//cap check all enemies
if (instance_number(oEnemyParent) >= max_active) exit;

//camera bounds for off camera spawns
var _cam = view_camera[0];
var _vx  = camera_get_view_x(_cam);
var _vy  = camera_get_view_y(_cam);
var _vw  = camera_get_view_width(_cam);
var _vh  = camera_get_view_height(_cam);

var _sx = 0;
var _sy = 0;
var _edge = irandom(3); // 0 = top, 1 = bottom, 2 = left, 3 = right

switch (_edge) {
    case 0:
        _sx = random_range(_vx - spawn_margin, _vx + _vw + spawn_margin);
        _sy = _vy - spawn_margin;
        break;
    case 1:
        _sx = random_range(_vx - spawn_margin, _vx + _vw + spawn_margin);
        _sy = _vy + _vh + spawn_margin;
        break;
    case 2:
        _sx = _vx - spawn_margin;
        _sy = random_range(_vy - spawn_margin, _vy + _vh + spawn_margin);
        break;
    case 3:
        _sx = _vx + _vw + spawn_margin;
        _sy = random_range(_vy - spawn_margin, _vy + _vh + spawn_margin);
        break;
}

// weighted enemy selec
var _enemy_obj = oEnemyBat;
var _roll = random(1);

if (wave_number >= 3 && _roll < 0.18) {
    _enemy_obj = oEnemyShield;
} else if (wave_number >= 2 && _roll < 0.42) {
    _enemy_obj = oEnemyMeter;
} else if (_roll < 0.68) {
    _enemy_obj = oEnemyHound;
}

//spawn them
instance_create_layer(_sx, _sy, "Instances", _enemy_obj);