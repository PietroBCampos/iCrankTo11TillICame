//collection of scripts for dial setup/updating
function dial_init() {
    global.dial = {
        volume: 1.0,
        min_volume: 1.0,
        cap_volume: 10.9,
        max_volume: 11.0,
        overdrive_min_vol: 10.6,
        overdrive_max_vol: 10.9,
        tier: 1,
        state: "NORMAL", // "NORMAL", "ELEVEN", "BLOWOUT"

        decay_per_sec: 0.65,
        decay_grace_timer: 0.0,
        decay_grace_max: 0.45,

        eleven_duration: 12.0,
        eleven_timer: 0.0,

        blowout_duration: 4.0,
        blowout_timer: 0.0,
        blowout_speed_mult: 1.35,

        just_entered_eleven: false,
        just_triggered_blowout: false,
        tier_changed: false
    };

    global.volume_level = 1.0;
    global.is_blowout   = false;
    global.score_mult   = 1.0;
}

function dial_get_tier(_vol) {
    if (_vol >= 11.0) return 5;
    if (_vol >= 10.0) return 4;
    if (_vol >= 7.0)  return 3;
    if (_vol >= 4.0)  return 2;
    return 1;
}

function dial_can_activate_eleven() {
    var _d = global.dial;
    return (_d.state == "NORMAL" && _d.volume >= _d.overdrive_min_vol && _d.volume <= _d.overdrive_max_vol);
}

function dial_add(_amount) {
    var _d = global.dial;
    if (_d.state != "NORMAL") exit;
    if (_amount <= 0) exit;

    var _progress = clamp((_d.volume - _d.min_volume) / max(0.01, (_d.cap_volume - _d.min_volume)), 0.0, 1.0);
    var _resistance = lerp(1.0, 0.30, power(_progress, 1.15));
    var _effective_gain = _amount * _resistance;

    var _prev_tier = _d.tier;
    _d.volume = clamp(_d.volume + _effective_gain, _d.min_volume, _d.cap_volume);
    _d.decay_grace_timer = _d.decay_grace_max;

    _d.tier = dial_get_tier(_d.volume);
    _d.tier_changed = (_d.tier != _prev_tier);

    global.volume_level = _d.volume;
    global.score_mult   = _d.volume;
}

function dial_activate_eleven() {
    if (!dial_can_activate_eleven()) return false;

    var _d = global.dial;
    _d.state = "ELEVEN";
    _d.volume = _d.max_volume;
    _d.tier = 5;
    _d.eleven_timer = _d.eleven_duration;
    _d.just_entered_eleven = true;

    global.is_blowout   = false;
    global.volume_level = _d.volume;
    global.score_mult   = 11.0;
    return true;
}

function dial_start_blowout() {
    var _d = global.dial;
    _d.state = "BLOWOUT";
    _d.volume = _d.min_volume;
    _d.tier = 1;
    _d.blowout_timer = _d.blowout_duration;
    _d.just_triggered_blowout = true;

    global.is_blowout   = true;
    global.volume_level = _d.volume;
    global.score_mult   = 1.0;
}

function dial_update(_dt) {
    var _d = global.dial;

    _d.just_entered_eleven = false;
    _d.just_triggered_blowout = false;
    _d.tier_changed = false;

    switch (_d.state) {
        case "NORMAL":
            if (_d.decay_grace_timer > 0) {
                _d.decay_grace_timer = max(0, _d.decay_grace_timer - _dt);
            } else if (_d.volume > _d.min_volume) {
                var _prev_tier = _d.tier;
                var _high_penalty = max(0, _d.volume - 7.0) * 0.14;
                var _rate = _d.decay_per_sec + _high_penalty;

                _d.volume = max(_d.min_volume, _d.volume - (_rate * _dt));
                _d.tier = dial_get_tier(_d.volume);
                _d.tier_changed = (_d.tier != _prev_tier);
            }
            global.is_blowout = false;
            break;

        case "ELEVEN":
            _d.volume = _d.max_volume;
            _d.tier = 5;
            _d.eleven_timer -= _dt;
            global.is_blowout = false;

            if (_d.eleven_timer <= 0) {
                dial_start_blowout();
            }
            break;

        case "BLOWOUT":
            _d.volume = _d.min_volume;
            _d.tier = 1;
            _d.blowout_timer -= _dt;
            global.is_blowout = true;

            if (_d.blowout_timer <= 0) {
                _d.state = "NORMAL";
                _d.decay_grace_timer = 0;
                global.is_blowout = false;
            }
            break;
    }

    global.volume_level = _d.volume;
    global.score_mult   = (_d.state == "ELEVEN") ? 11.0 : _d.volume;
}