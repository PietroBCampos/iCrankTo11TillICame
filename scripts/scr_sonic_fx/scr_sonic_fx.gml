//helper script for sonic visual effects
function spawn_sonic_fx(_x, _y, _sprite, _angle, _scale_end, _life, _col_array, _glow_power) {
    var _fx = instance_create_layer(_x, _y, layer, oSonicFX);
    _fx.sprite_index = _sprite;
    _fx.image_angle  = _angle;
    _fx.end_scale    = _scale_end;
    _fx.life_max     = max(1, _life);
    _fx.life         = _fx.life_max;
    _fx.glow_col     = _col_array;
    _fx.glow_power   = _glow_power;
    return _fx;
}