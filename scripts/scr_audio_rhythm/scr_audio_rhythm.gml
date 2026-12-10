//collection of scripts for keeping up with the music
function audio_rhythm_init(_stem_bpm, _riff_bpm) {
    var _raw_len = audio_sound_length(mus_drums);
    var _trim_sec = 0.12; 
    var _start_sec = 0.10;

    global.rhythm = {
        bpm: _stem_bpm,
        riff_bpm: _riff_bpm,
        sec_per_beat: 60 / _stem_bpm,
        raw_length: _raw_len,
        loop_trim_sec: _trim_sec,
        start_offset: _start_sec,
        loop_length: max(0.1, _raw_len - _trim_sec),
        guitar_trim: 0.75,
        lead_trim: 0.75,
        beat_progress: 0,
        beat_count: 0,
        on_beat_triggered: false,
        eleven_active: false,
        eleven_sound_id: -1,

        stems: {
            drums:  audio_play_sound(mus_drums, 10, true),
            bass:   audio_play_sound(mus_bass, 10, true),
            guitar: audio_play_sound(mus_guitar, 10, true),
            lead:   audio_play_sound(mus_lead, 10, true)
        }
    };

    var _stems = global.rhythm.stems;
    audio_sound_set_track_position(_stems.drums,  _start_sec);
    audio_sound_set_track_position(_stems.bass,   _start_sec);
    audio_sound_set_track_position(_stems.guitar, _start_sec);
    audio_sound_set_track_position(_stems.lead,   _start_sec);

    audio_sound_gain(_stems.drums,  0.6, 0);
    audio_sound_gain(_stems.bass,   0.0, 0);
    audio_sound_gain(_stems.guitar, 0.0, 0);
    audio_sound_gain(_stems.lead,   0.0, 0);
}

function audio_rhythm_update(_volume_level) {
    var _r = global.rhythm;
    var _stems = _r.stems;

    var _track_pos = audio_sound_get_track_position(_stems.drums);
    if (audio_is_playing(_stems.drums) && _track_pos >= _r.loop_length) {
        _track_pos = _r.start_offset;
        audio_sound_set_track_position(_stems.drums,  _r.start_offset);
        audio_sound_set_track_position(_stems.bass,   _r.start_offset);
        audio_sound_set_track_position(_stems.guitar, _r.start_offset);
        audio_sound_set_track_position(_stems.lead,   _r.start_offset);
    }

    var _total_beats = max(0, _track_pos - _r.start_offset) / _r.sec_per_beat;
    var _current_beat_index = floor(_total_beats);
    if (_current_beat_index != _r.beat_count) {
        _r.beat_count = _current_beat_index;
        _r.on_beat_triggered = false;
    }
    _r.beat_progress = frac(_total_beats);

    var _is_eleven = (_volume_level >= 11.0 && !global.is_blowout);

    if (_is_eleven && !_r.eleven_active) {
        _r.eleven_active = true;

        if (audio_is_playing(_r.eleven_sound_id)) {
            audio_stop_sound(_r.eleven_sound_id);
        }

        _r.eleven_sound_id = audio_play_sound(mus_riff_eleven, 20, false);
        audio_sound_gain(_r.eleven_sound_id, 1.0, 0);
    } else if (!_is_eleven && _r.eleven_active) {
        _r.eleven_active = false;
    }

    var _riff_still_ringing = audio_is_playing(_r.eleven_sound_id);

    var _gain_drums  = clamp(0.4 + (_volume_level * 0.06), 0.4, 1.0);
    var _gain_bass   = clamp((_volume_level - 2.5) / 2.5, 0.0, 1.0);
    var _gain_guitar = clamp((_volume_level - 5.5) / 2.5, 0.0, 1.0) * _r.guitar_trim;
    var _gain_lead   = clamp((_volume_level - 8.5) / 2.0, 0.0, 1.0) * _r.lead_trim;

    if (_r.eleven_active) {
        _gain_drums  = 0.15;
        _gain_bass   = 0.0;
        _gain_guitar = 0.0;
        _gain_lead   = 0.0;
    } else if (global.is_blowout) {
        _gain_drums  = _riff_still_ringing ? 0.15 : 0.3;
        _gain_bass   = 0.0;
        _gain_guitar = 0.0;
        _gain_lead   = 0.0;
    }

    var _sync_threshold = 0.015;
    var _followers = [
        { id: _stems.bass,   target_gain: _gain_bass },
        { id: _stems.guitar, target_gain: _gain_guitar },
        { id: _stems.lead,   target_gain: _gain_lead }
    ];

    for (var i = 0; i < array_length(_followers); i++) {
        var _f = _followers[i];
        var _cur_gain = audio_sound_get_gain(_f.id);

        if (audio_is_playing(_f.id) && (_cur_gain <= 0.01 || (_cur_gain <= 0.05 && _f.target_gain > 0.01))) {
            var _diff = abs(audio_sound_get_track_position(_f.id) - _track_pos);
            if (_diff > _sync_threshold && _diff < (_r.loop_length - _sync_threshold)) {
                audio_sound_set_track_position(_f.id, _track_pos);
            }
        }
    }

    audio_sound_gain(_stems.drums,  _gain_drums,  100);
    audio_sound_gain(_stems.bass,   _gain_bass,   100);
    audio_sound_gain(_stems.guitar, _gain_guitar, 100);
    audio_sound_gain(_stems.lead,   _gain_lead,   100);
}

function rhythm_check_beat(_tolerance_ms, _consume_beat) {
    var _r = global.rhythm;
    if (_consume_beat && _r.on_beat_triggered) return false;

    var _tol_sec = _tolerance_ms / 1000;
    var _tol_fraction = _tol_sec / _r.sec_per_beat;

    var _prog = _r.beat_progress;
    var _is_hit = (_prog <= _tol_fraction) || (_prog >= (1.0 - _tol_fraction));

    if (_is_hit && _consume_beat) {
        _r.on_beat_triggered = true;
    }

    return _is_hit;
}

function sfx_play_pitched(_sound_id, _min_pitch, _max_pitch, _gain) {
    var _snd = audio_play_sound(_sound_id, 5, false);
    audio_sound_pitch(_snd, random_range(_min_pitch, _max_pitch));
    audio_sound_gain(_snd, _gain, 0);
    return _snd;
}

function audio_play_blowout_pop() {
    return sfx_play_pitched(choose(snd_pop_1, snd_pop_2, snd_pop_3, snd_pop_4), 0.94, 1.08, 0.95);
}

function audio_rhythm_cleanup() {
    var _r = global.rhythm;
    audio_stop_sound(_r.stems.drums);
    audio_stop_sound(_r.stems.bass);
    audio_stop_sound(_r.stems.guitar);
    audio_stop_sound(_r.stems.lead);

    if (audio_is_playing(_r.eleven_sound_id)) {
        audio_stop_sound(_r.eleven_sound_id);
    }
}