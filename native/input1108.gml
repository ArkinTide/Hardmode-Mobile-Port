// Normalize the touch stick radially so a resting finger cannot build up speed.
function scrHMTouchStrength1108(_distance, _radius) {
    return clamp((_distance / max(1, _radius) - 0.12) / 0.88, 0, 1);
}

function scrHMTouchSteer1108(_limit, _acceleration, _strength, _heading) {
    if (_limit <= 0 || speed > _limit) return;
    var _wanted = min(_limit, _limit * _strength + friction);
    var _dx = lengthdir_x(_wanted, _heading) - hspeed;
    var _dy = lengthdir_y(_wanted, _heading) - vspeed;
    var _error = point_distance(0, 0, _dx, _dy);
    if (_error > 0) {
        var _fraction = min(1, _acceleration / _error);
        hspeed += _dx * _fraction;
        vspeed += _dy * _fraction;
    }
}

function scrHMTouchAimCandidate1108(_target, _raw, _left, _top, _right, _bottom) {
    if (!instance_is(_target, enemy) || _target.team == team || (_target[$ "hp"] ?? 0) <= 0) return false;
    if (!_target.visible || (_target.image_alpha <= 0 && !(_target[$ "swimming"] ?? false))) return false;
    if (_target.x <= _left || _target.x >= _right || _target.y <= _top || _target.y >= _bottom) return false;
    return abs(angle_difference(_raw, point_direction(x, y, _target.x, _target.y))) <= 35;
}

function scrHMTouchAimPick1108(_raw, _left, _top, _right, _bottom) {
    if (_right <= _left || _bottom <= _top) return noone;
    var _nearby = ds_list_create();
    var _count = collision_rectangle_list(_left, _top, _right, _bottom, enemy, false, true, _nearby, false);
    var _best = noone, _best_dist = infinity;
    for (var _i = 0; _i < _count; ++_i) {
        var _target = _nearby[| _i];
        if (!scrHMTouchAimCandidate1108(_target, _raw, _left, _top, _right, _bottom)) continue;
        var _dx = _target.x - x, _dy = _target.y - y;
        var _dist = _dx * _dx + _dy * _dy;
        if (_dist >= _best_dist || !scrTargetIsVisible(_target)) continue;
        _best_dist = _dist;
        _best = _target;
    }
    ds_list_destroy(_nearby);
    return _best;
}

function scrHMTouchAim1108() {
    var _raw = KeyCont.dir_fire[index];
    var _ability = KeyCont.press_spec[index]
        && (race == Race.Plant || race == Race.Venuz || race == Race.Steroids || race == Race.Skeleton);
    var _edge = KeyCont.press_fire[index] || KeyCont.release_fire[index] || _ability;
    var _shooting = _edge || clicked || KeyCont.hold_fire[index];
    if (!_shooting || scr_weapon_is_melee(wep) || (race == Race.Rogue && KeyCont.hold_spec[index])) {
        aimassist_target = noone;
        hm_touch_aim_cooldown1108 = 0;
        return _raw;
    }

    var _left = max(view_xview, x - game_screen_width * 0.67);
    var _right = min(view_xview + view_width, x + game_screen_width * 0.67);
    var _top = max(view_yview, y - game_screen_height * 0.5);
    var _bottom = min(view_yview + view_height, y + game_screen_height * 0.5);
    var _target = aimassist_target;
    if (scrHMTouchAimCandidate1108(_target, _raw, _left, _top, _right, _bottom) && scrTargetIsVisible(_target)) {
        aimassist_direction = point_direction(x, y, _target.x, _target.y);
        return aimassist_direction;
    }

    // Retarget immediately on a firing edge, lost lock or deliberate turn.
    // A held trigger with no valid target does not run a full query every frame.
    var _turn = abs(angle_difference(_raw, self[$ "hm_touch_aim_heading1108"] ?? _raw)) >= 10;
    var _next = (self[$ "hm_touch_aim_cooldown1108"] ?? 0) - timescale;
    if (_edge || _turn || _target != noone || _next <= 0) {
        _target = scrHMTouchAimPick1108(_raw, _left, _top, _right, _bottom);
        hm_touch_aim_heading1108 = _raw;
        _next = 2;
    }
    hm_touch_aim_cooldown1108 = _next;
    aimassist_target = _target;
    if (!instance_exists(_target)) return _raw;
    aimassist_direction = point_direction(x, y, _target.x, _target.y);
    return aimassist_direction;
}
