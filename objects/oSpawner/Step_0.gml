if (!spawn_enabled) exit;
if (!object_exists(oEnemyBat)) exit;

var _dt = delta_time / 1000000;

if (keyboard_check_pressed(ord("G"))) {
    spawn_timer = 0;
}

spawn_timer -= _dt;

if (spawn_timer <= 0) {
    var _active = instance_number(oEnemyBat);

    if (_active < max_active_enemies) {
        var _vx = 0;
        var _vy = 0;
        var _vw = room_width;
        var _vh = room_height;

        if (view_enabled && view_visible[0] && view_camera[0] != -1) {
            _vx = camera_get_view_x(view_camera[0]);
            _vy = camera_get_view_y(view_camera[0]);
            _vw = camera_get_view_width(view_camera[0]);
            _vh = camera_get_view_height(view_camera[0]);
        }

        var _off_pad = 36;
        var _sx = _vx - _off_pad;
        var _sy = _vy - _off_pad;
        var _found_spot = false;

        for (var _attempt = 0; _attempt < 20; _attempt++) {
            var _side = irandom(3);
            var _tx = 0;
            var _ty = 0;

            switch (_side) {
                case 0:
                    _tx = random_range(_vx - _off_pad, _vx + _vw + _off_pad);
                    _ty = _vy - _off_pad;
                    break;
                case 1:
                    _tx = _vx + _vw + _off_pad;
                    _ty = random_range(_vy - _off_pad, _vy + _vh + _off_pad);
                    break;
                case 2:
                    _tx = random_range(_vx - _off_pad, _vx + _vw + _off_pad);
                    _ty = _vy + _vh + _off_pad;
                    break;
                case 3:
                    _tx = _vx - _off_pad;
                    _ty = random_range(_vy - _off_pad, _vy + _vh + _off_pad);
                    break;
            }

            _tx = clamp(_tx, edge_margin, max(edge_margin + 1, room_width - edge_margin));
            _ty = clamp(_ty, edge_margin, max(edge_margin + 1, room_height - edge_margin));

            var _inside_view = (_tx > _vx && _tx < _vx + _vw && _ty > _vy && _ty < _vy + _vh);
            if (!_inside_view) {
                _sx = _tx;
                _sy = _ty;
                _found_spot = true;
                break;
            }
        }

        if (!_found_spot) {
            var _px = oPlayer.x;
            var _py = oPlayer.y;
            for (var _f = 0; _f < 12; _f++) {
                var _ang = random(360);
                var _fx = clamp(_px + lengthdir_x(320, _ang), edge_margin, room_width - edge_margin);
                var _fy = clamp(_py + lengthdir_y(320, _ang), edge_margin, room_height - edge_margin);
                if (point_distance(_fx, _fy, _px, _py) >= safe_radius) {
                    _sx = _fx;
                    _sy = _fy;
                    _found_spot = true;
                    break;
                }
            }
        }

        var _enemy_layer = "Instances";
        var _enemy = instance_create_layer(_sx, _sy, _enemy_layer, oEnemyBat);

        if (_enemy != noone) {
            _enemy.spawn_grace = 0.45;
            spawns_in_wave++;
            if (spawns_in_wave >= wave_quota) {
                wave_number++;
                spawns_in_wave = 0;
                wave_quota += 3;
            }
        }
    }

    var _vol = global.volume_level;
    var _vol_t = clamp((_vol - 1.0) / 10.0, 0.0, 1.0);
    var _next_interval = lerp(spawn_interval, min_interval, _vol_t);

    if (global.is_blowout) {
        _next_interval *= 1.5;
    }

    spawn_timer = _next_interval;
}