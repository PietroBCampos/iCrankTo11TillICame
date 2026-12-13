//delta time
var _dt = delta_time / 1000000;

shake_timer = max(0, shake_timer - 1);

if (!logo_done) {
    logo_anim += _dt * logo_speed;
    if (logo_anim >= 1.0) {
        logo_anim = 1.0;
        logo_done = true;
        room_goto(rm_menu);
    }
}