//delta time
var _dt = delta_time / 1000000;

dial_update(_dt);
//run script every tick
audio_rhythm_update(global.volume_level);

//camera step
var _cam = view_camera[0];
if (_cam != -1) {
    var _aim = oPlayer.aim_dir;
    var _target_x = oPlayer.x + lengthdir_x(cam_look_ahead, _aim) - (cam_w * 0.5);
    var _target_y = oPlayer.y + lengthdir_y(cam_look_ahead, _aim) - (cam_h * 0.5);

    _target_x = clamp(_target_x, 0, max(0, room_width - cam_w));
    _target_y = clamp(_target_y, 0, max(0, room_height - cam_h));

    cam_x = lerp(cam_x, _target_x, cam_smooth);
    cam_y = lerp(cam_y, _target_y, cam_smooth);

    if (cam_shake_mag > 0.05) {
        cam_shake_x = random_range(-cam_shake_mag, cam_shake_mag);
        cam_shake_y = random_range(-cam_shake_mag, cam_shake_mag);
        cam_shake_mag *= 0.84;
    } else {
        cam_shake_mag = 0;
        cam_shake_x   = 0;
        cam_shake_y   = 0;
    }

    camera_set_view_pos(
        _cam,
        clamp(cam_x + cam_shake_x, 0, max(0, room_width - cam_w)),
        clamp(cam_y + cam_shake_y, 0, max(0, room_height - cam_h))
    );
}