//simple camera var setup
cam_w = 1280;
cam_h = 720;
cam_x = 0;
cam_y = 0;
cam_smooth = 0.14;
cam_look_ahead = 48;

cam_shake_mag = 0;
cam_shake_x = 0;
cam_shake_y = 0;

//camera setup
var _cam = view_camera[0];
if (_cam == -1) {
    _cam = camera_create_view(0, 0, cam_w, cam_h);
    view_camera[0] = _cam;
} else {
    camera_set_view_size(_cam, cam_w, cam_h);
}
cam_x = clamp(oPlayer.x - cam_w * 0.5, 0, max(0, room_width - cam_w));
cam_y = clamp(oPlayer.y - cam_h * 0.5, 0, max(0, room_height - cam_h));
camera_set_view_pos(_cam, cam_x, cam_y);

//init scripts
dial_init();
audio_rhythm_init(140, 120);