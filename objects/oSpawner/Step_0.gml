if (spawned_so_far >= spawn_count) {
	instance_destroy();
	return;
}

//delta time
var _dt = delta_time / 1000000;

spawn_timer -= _dt;

if (spawn_timer <= 0) {
	var _ang = random(360);
	var _dist = random_range(0, spawn_radius);
	var _sx = clamp(x + lengthdir_x(_dist, _ang), 24, room_width - 24);
	var _sy = clamp(y + lengthdir_y(_dist, _ang), 24, room_height - 24);

	instance_create_layer(_sx, _sy, "Instances", enemy_obj);
	spawned_so_far++;
	spawn_timer = spawn_delay;
}